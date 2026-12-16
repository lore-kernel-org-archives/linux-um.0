Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C33606A68B
	for <linux-um@archiver.kernel.org>; Wed, 16 Dec 2026 01:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rneR/KsW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWwYPGSa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RgmKQcOOJiN16MvLioHXkb6II4Fo/7Jy+/B6Y/PKkf4=; b=rneR/KsWpRRAiY
	mUmVamfgSiVteqM458Yyt6GK2p0nFIySHNHvOjcq6I41cwecZ5VupO6jiuERJy1KVBNHV1nLRCBdh
	szAJoocNRHIxSCTl9LsMSv4VGzo0VWeaDTlOCIwcdHohcCAf8cp+O/i9oAAfSiknPCl4EbgAv4cqL
	Q0VL3loxPb3CGMoHtocLGMTOU83XuGJv6Az9uTbXUnXSwj1vi7XxAXe9aJjZgikhTgjKsWJXtYdQd
	DbEEkveXDe/hNVDmtG+40SfZJc8KXXnfx5aCQftzZWiflrASaFBQpkyEZ+p1JP1WOIhpAK8Ii3mcd
	qAmCDgovbEFqLYCOlWMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqN-0000000C2qX-17bU;
	Wed, 16 Dec 2026 01:30:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqM-0000000C2q1-1QEP
	for linux-um@lists.infradead.org;
	Wed, 16 Dec 2026 01:30:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C49E6612C7;
	Wed, 16 Dec 2026 01:30:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C651F01562;
	Wed, 16 Dec 2026 01:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384609;
	bh=RgmKQcOOJiN16MvLioHXkb6II4Fo/7Jy+/B6Y/PKkf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eWwYPGSaOJKu4IbSM1mNX+R3TJ6tuhHrStk+FcLOVO8/g9QM3zGd2TUO1Rbidi5X+
	 iHDPdRrhUnvPsrzefaKtcJ1ns/3GikD6P2NVVpoRiflRZtiQs1UBWQQKhDvC9z8zBU
	 grCWqZuL9xisz1H3ekirNxxCCFzjyvGkmrFw4wFbzLQLQoovOGchlWeukzyDvLitut
	 WGGS+Vf+PBgAm1imjRvauYJ0BmwisQANqqRzru9fjzlsm/QMTARrKs6MeYphJCAyWP
	 1p4kqrciua1bfrMjZTFhXBMwZO06P7DTWmthrpG6nXpmouK+dZUtOrFAPCw2/JfC1+
	 Z/kMfPIwt6wVA==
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
Subject: [PATCH 2/8] char: misc: introduce a core-owned misc_device
Date: Wed, 16 Dec 2026 02:29:43 +0100
Message-ID: <20261216012953.2904373-3-dakr@kernel.org>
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

struct miscdevice is driver-owned and serves as an object representation
of a misc device for registration purposes only, i.e. it is best
described as a registration descriptor. There is no guarantee about its
lifetime beyond the misc device being registered, and its existence does
not imply that the device is registered.

In order to synchronize file operations with misc_deregister(), we need
a place to store the corresponding synchronization primitives that
remain valid for as long as there are open files.

Introduce struct misc_device as the actual class device to provide that
storage. Its embedded struct device replaces the
device_create_with_groups() allocation referenced by
miscdevice->this_device.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/char/misc.c | 75 +++++++++++++++++++++++++++++++++++++--------
 1 file changed, 63 insertions(+), 12 deletions(-)

diff --git a/drivers/char/misc.c b/drivers/char/misc.c
index 532bb93bd8c1..0d91539c11d5 100644
--- a/drivers/char/misc.c
+++ b/drivers/char/misc.c
@@ -50,6 +50,17 @@
 #include <linux/tty.h>
 #include <linux/kmod.h>
 #include <linux/gfp.h>
+#include <linux/slab.h>
+
+/*
+ * Core-owned class device. The driver owns the registration descriptor and
+ * keeps it valid until misc_deregister() returns. References to dev may keep
+ * this object alive beyond that point, but do not keep registration alive.
+ */
+struct misc_device {
+	struct device dev;
+	struct miscdevice *reg_desc;
+};
 
 /*
  * Head entry for the doubly linked miscdevice list
@@ -173,7 +184,8 @@ static int misc_open(struct inode *inode, struct file *file)
 
 static char *misc_devnode(const struct device *dev, umode_t *mode)
 {
-	const struct miscdevice *c = dev_get_drvdata(dev);
+	const struct misc_device *mdev = container_of_const(dev, struct misc_device, dev);
+	const struct miscdevice *c = mdev->reg_desc;
 
 	if (mode && c->mode)
 		*mode = c->mode;
@@ -187,6 +199,46 @@ static const struct class misc_class = {
 	.devnode	= misc_devnode,
 };
 
+static void misc_device_release(struct device *dev)
+{
+	struct misc_device *mdev = container_of(dev, struct misc_device, dev);
+
+	kfree(mdev);
+}
+
+static struct device *misc_device_create(struct miscdevice *misc)
+{
+	struct misc_device *mdev;
+	int err;
+
+	mdev = kzalloc_obj(*mdev);
+	if (!mdev)
+		return ERR_PTR(-ENOMEM);
+
+	mdev->reg_desc = misc;
+	device_initialize(&mdev->dev);
+	mdev->dev.devt = MKDEV(MISC_MAJOR, misc->minor);
+	mdev->dev.class = &misc_class;
+	mdev->dev.parent = misc->parent;
+	mdev->dev.groups = misc->groups;
+	mdev->dev.release = misc_device_release;
+	dev_set_drvdata(&mdev->dev, misc);
+
+	err = dev_set_name(&mdev->dev, "%s", misc->name);
+	if (err)
+		goto err_put_device;
+
+	err = device_add(&mdev->dev);
+	if (err)
+		goto err_put_device;
+
+	return &mdev->dev;
+
+err_put_device:
+	put_device(&mdev->dev);
+	return ERR_PTR(err);
+}
+
 static const struct file_operations misc_fops = {
 	.owner		= THIS_MODULE,
 	.open		= misc_open,
@@ -202,10 +254,14 @@ static const struct file_operations misc_fops = {
  *	and placed in the minor field of the structure. For other cases
  *	the minor number requested is used.
  *
- *	The structure passed is linked into the kernel and may not be
- *	destroyed until it has been unregistered. By default, an open()
- *	syscall to the device sets file->private_data to point to the
- *	structure. Drivers don't need open in fops for this.
+ *	The caller owns @misc, which is linked into the kernel and must
+ *	remain valid until misc_deregister() returns. The associated class
+ *	device is owned by misc core and may outlive the registration if
+ *	other references to it remain. Such references do not extend the
+ *	lifetime of @misc or the driver's resources.
+ *
+ *	By default, an open() syscall to the device sets file->private_data
+ *	to point to @misc. Drivers don't need open in fops for this.
  *
  *	A zero is returned on success and a negative errno code for
  *	failure.
@@ -213,7 +269,6 @@ static const struct file_operations misc_fops = {
 
 int misc_register(struct miscdevice *misc)
 {
-	dev_t dev;
 	int err = 0;
 	bool is_dynamic = (misc->minor == MISC_DYNAMIC_MINOR);
 
@@ -250,11 +305,7 @@ int misc_register(struct miscdevice *misc)
 		}
 	}
 
-	dev = MKDEV(MISC_MAJOR, misc->minor);
-
-	misc->this_device =
-		device_create_with_groups(&misc_class, misc->parent, dev,
-					  misc, misc->groups, "%s", misc->name);
+	misc->this_device = misc_device_create(misc);
 	if (IS_ERR(misc->this_device)) {
 		misc_minor_free(misc->minor);
 		if (is_dynamic) {
@@ -287,7 +338,7 @@ void misc_deregister(struct miscdevice *misc)
 {
 	mutex_lock(&misc_mtx);
 	list_del_init(&misc->list);
-	device_destroy(&misc_class, MKDEV(MISC_MAJOR, misc->minor));
+	device_unregister(misc->this_device);
 	misc_minor_free(misc->minor);
 	if (misc->minor > MISC_DYNAMIC_MINOR)
 		misc->minor = MISC_DYNAMIC_MINOR;
-- 
2.56.1


