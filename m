Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D511606A32E
	for <linux-um@archiver.kernel.org>; Wed, 16 Dec 2026 01:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OnA2lNfN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYDJs9R+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tk7MNiLpbQocZ7eooU7U/tGnw1+45gI1Y45o6Dw3V/s=; b=OnA2lNfN8eaJmE
	gEnrHWGBZwRiWk80Pkkxa4KtFISXCbpfCxkzzu/2VZFFdhJEUu525UgplNYENh1b/Gq25vvgUIjEa
	8RDLcttbPCQpqXG9C9bzkxF4OHUYMC5i3Wk8jPMfgQO+4r3KMIs+rnmf1/7N9wpSoZyRWgYDd4AaG
	Y1NiWQjw61fa5JP/G/X+mP/nyzC3ubSGAWfl54siDqa/lg8f3boxPn9r4G4hNdkwFtLs0OkHh+KkH
	1WjB45qgyIKrkTthILZPxAcarwmY7d1cSouTSiQrZML0FWbQzZVAdoPKUCMuv1xhqX6tYprVI7Tjd
	hczr9g+8nJLCZoTq4Nug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqY-0000000C2yS-3q55;
	Wed, 16 Dec 2026 01:30:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqW-0000000C2wz-3B8w
	for linux-um@lists.infradead.org;
	Wed, 16 Dec 2026 01:30:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3752861CED;
	Wed, 16 Dec 2026 01:30:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE0F51F01562;
	Wed, 16 Dec 2026 01:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384619;
	bh=Tk7MNiLpbQocZ7eooU7U/tGnw1+45gI1Y45o6Dw3V/s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JYDJs9R+1Qryw+aTIBB+epXY1LJI55XWyFaQNhSeJolHIevkbhywbgM7QBiOVf5lY
	 j34YDauh9WDHRPK+dQusaSAQpBcA+de22CTVEKgL/FHBaE3NjUbJf79lOloW/epmYJ
	 8218GZ2x1OiVKak8deWDpQC+Ar2VP/Y691crUyjnJoFVp8D2sthA/CF/iqYoLkTnxl
	 tkzLgPSeImbOFARksGzzyo9wr40MdJKD/b3jYSZ+pyB/EAVChGbQGtGPOU22Vt5nPg
	 jCt+St1NthE/eGCvR59rodg0oQzm+Aul/NUAPn1zVBpDq/v3Fy58xFczSLS7o/YMgK
	 Sf50AARkAKAOg==
From: Danilo Krummrich <dakr@kernel.org>
To: arnd@arndb.de,
	gregkh@linuxfoundation.org,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	graf@amazon.com,
	aliceryhl@google.com
Cc: linux-kernel@vger.kernel.org,
	linux-um@lists.infradead.org,
	aws-nitro-enclaves-devel@amazon.com,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 6/8] char: misc: add ioctl support to struct misc_ops
Date: Wed, 16 Dec 2026 02:29:47 +0100
Message-ID: <20261216012953.2904373-7-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216012953.2904373-1-dakr@kernel.org>
References: <20261216012953.2904373-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: linux-um@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-um.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-um/>
List-Post: <mailto:linux-um@lists.infradead.org>
List-Help: <mailto:linux-um-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-um>,
 <mailto:linux-um-request@lists.infradead.org?subject=subscribe>
Sender: "linux-um" <linux-um-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow misc drivers implementing ioctls to make use of the
synchronization provided by struct misc_ops.

Since the misc core has no knowledge of the individual drivers' ioctl
ABIs, leave compat handling to the driver. Provide
misc_compat_ptr_ioctl() as the equivalent of compat_ptr_ioctl() for
struct misc_ops.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/char/misc.c        | 54 ++++++++++++++++++++++++++++++++++++++
 include/linux/miscdevice.h | 20 +++++++++++++-
 2 files changed, 73 insertions(+), 1 deletion(-)

diff --git a/drivers/char/misc.c b/drivers/char/misc.c
index d1f6f3c1f869..4939cc7db55c 100644
--- a/drivers/char/misc.c
+++ b/drivers/char/misc.c
@@ -36,6 +36,7 @@
 
 #include <linux/module.h>
 
+#include <linux/compat.h>
 #include <linux/fs.h>
 #include <linux/errno.h>
 #include <linux/miscdevice.h>
@@ -191,9 +192,62 @@ static int misc_release(struct inode *inode, struct file *file)
 	return 0;
 }
 
+static long misc_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
+{
+	struct misc_file *mfile = file->private_data;
+	struct miscdevice *misc;
+
+	revocable_try_access_or_return(&mfile->mdev->revocable, misc);
+	if (!misc->ops->ioctl)
+		return -ENOTTY;
+
+	return misc->ops->ioctl(misc, mfile, cmd, arg);
+}
+
+#ifdef CONFIG_COMPAT
+/**
+ * misc_compat_ptr_ioctl - forward a compat ioctl to the native ioctl callback
+ * @misc: registration descriptor
+ * @file: per-open file context
+ * @cmd: ioctl command
+ * @arg: userspace argument
+ *
+ * Set &struct misc_ops.compat_ioctl to this helper if the command numbers
+ * match for 32-bit and 64-bit userspace and all commands either ignore
+ * @arg or take a pointer to a type with the same layout in both ABIs.
+ *
+ * Return: The result of the native ioctl callback or -ENOIOCTLCMD if absent.
+ */
+long misc_compat_ptr_ioctl(struct miscdevice *misc, struct misc_file *file,
+			   unsigned int cmd, unsigned long arg)
+{
+	if (!misc->ops->ioctl)
+		return -ENOIOCTLCMD;
+
+	return misc->ops->ioctl(misc, file, cmd, (unsigned long)compat_ptr(arg));
+}
+EXPORT_SYMBOL(misc_compat_ptr_ioctl);
+
+static long misc_compat_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
+{
+	struct misc_file *mfile = file->private_data;
+	struct miscdevice *misc;
+
+	revocable_try_access_or_return(&mfile->mdev->revocable, misc);
+	if (!misc->ops->compat_ioctl)
+		return -ENOTTY;
+
+	return misc->ops->compat_ioctl(misc, mfile, cmd, arg);
+}
+#endif
+
 static const struct file_operations misc_file_fops = {
 	.owner		= THIS_MODULE,
 	.release	= misc_release,
+	.unlocked_ioctl	= misc_ioctl,
+#ifdef CONFIG_COMPAT
+	.compat_ioctl	= misc_compat_ioctl,
+#endif
 };
 
 static int __misc_open_legacy(struct inode *inode, struct file *file,
diff --git a/include/linux/miscdevice.h b/include/linux/miscdevice.h
index d8eaf0096740..fe93b0c50709 100644
--- a/include/linux/miscdevice.h
+++ b/include/linux/miscdevice.h
@@ -101,7 +101,8 @@ struct miscdevice {
 
 /**
  * struct misc_file - core-owned per-open context for misc_ops
- * @file: Borrowed VFS file, valid during open and always %NULL during close.
+ * @file: Borrowed VFS file, valid during open, ioctl and compat_ioctl.
+ *	Always %NULL during close.
  * @driver_priv: Per-open driver data, initialized by open and released by close.
  * @mdev: Core-owned reference to the misc class device.
  *
@@ -129,6 +130,12 @@ struct misc_file {
  *	@open succeeds, or if @open is omitted, on final file release or device
  *	deregistration, whichever happens first. The VFS file may already
  *	have been released.
+ * @ioctl: Optional callback for native ioctl commands.
+ * @compat_ioctl: Optional callback for 32-bit userspace on a 64-bit kernel.
+ *	See misc_compat_ptr_ioctl() for compatible pointer arguments.
+ *
+ * The core returns -ENOTTY for a missing ioctl callback and -ENODEV once
+ * access has been revoked.
  *
  * The driver must keep the registration descriptor valid at least until
  * misc_deregister() returns. No driver callbacks run after it returns.
@@ -141,8 +148,19 @@ struct misc_file {
 struct misc_ops {
 	int (*open)(struct miscdevice *reg_desc, struct misc_file *file);
 	void (*close)(struct miscdevice *reg_desc, struct misc_file *file);
+	long (*ioctl)(struct miscdevice *reg_desc, struct misc_file *file,
+		      unsigned int cmd, unsigned long arg);
+	long (*compat_ioctl)(struct miscdevice *reg_desc, struct misc_file *file,
+			     unsigned int cmd, unsigned long arg);
 };
 
+#ifdef CONFIG_COMPAT
+long misc_compat_ptr_ioctl(struct miscdevice *misc, struct misc_file *file,
+			   unsigned int cmd, unsigned long arg);
+#else
+#define misc_compat_ptr_ioctl NULL
+#endif
+
 extern int misc_register(struct miscdevice *misc);
 extern void misc_deregister(struct miscdevice *misc);
 
-- 
2.56.1


