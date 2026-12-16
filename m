Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CC2606A68E
	for <linux-um@archiver.kernel.org>; Wed, 16 Dec 2026 01:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ailNMiSH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBRjqYSs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NrVUAE0jDhNoDoxiIlmOHrZ6C01CBY9cg3IenD5iT74=; b=ailNMiSHEX7LX6
	ie0nv0x1vTiyI6IkNcpiXL4w3IyNu3emA5VM0s/XWz1eXqc6dqAx1u+4ui+RaO/azHlgwN4n6gNRq
	gW5ltP7oiUQ68hTiUMPbwhQL784m/1/b18tNgtI4KojqYVbxHLPWBiq4wQBXPVAy+s1FMm1nzzVdk
	Buvf14Q2ACy1pFNyoKjOriP+TGINxKhXMaH84kiK5DAH006/0Io3TGwatSIPNydK8wuBC6c7qUwMC
	KzIPlV0XFoAtAbL8yQ7D4SqfJJAjyp6kgE1zSmtO0O8s5aezjBDwQ58c03jlS9qwP17xVZZXbOyzj
	eCLQ0OKAydiiJXmtETEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqZ-0000000C2zb-437q;
	Wed, 16 Dec 2026 01:30:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqY-0000000C2yP-3WeB
	for linux-um@lists.infradead.org;
	Wed, 16 Dec 2026 01:30:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9786B4175A;
	Wed, 16 Dec 2026 01:30:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568E51F00936;
	Wed, 16 Dec 2026 01:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384622;
	bh=NrVUAE0jDhNoDoxiIlmOHrZ6C01CBY9cg3IenD5iT74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eBRjqYSsE44GxZqqLb3mTEHfMQbIiTgNjG6T/pNgdPYQJf5pYKG6AKNVsIM/JEZci
	 flGi0/6a4o0O6RQdbF6IF6osdVlqv3TK11N7H/2rM/U2drcbPi15rPwl01859CAGP4
	 XGn2pkVS4pMuW5KHqYers8CDR8/JD1yjZHUpiwJqPza6oGBAAARPBOQ7VGKwConyYV
	 0R5ySh2U/Fxp104fRSeth7hTC7/NwbL/F8fzkaBj4QQrzZzoGRed4zcP8SYfk9745m
	 T0EP/+L0/48uedB8dhR2jJTRCYeVrfYPoUdmb10Keqko0Q9J60/WUDhJWslCsw2bbo
	 OSIRVtYvuePDA==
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
Subject: [PATCH 7/8] misc: nsm: synchronize ioctls with driver unbind
Date: Wed, 16 Dec 2026 02:29:48 +0100
Message-ID: <20261216012953.2904373-8-dakr@kernel.org>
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

When the virtio device is unbound from the driver, userspace can still
issue ioctls on an open file descriptor for /dev/nsm. At this point
devres has already freed struct nsm and nsm_dev_ioctl() may dereference
it when acquiring nsm->lock.

In addition, nsm_device_remove() deletes the virtqueue while an ioctl
may still be using it.

Thus, make use of struct misc_ops and call misc_deregister() before
tearing down the virtqueue. This prevents further ioctls from reaching
the driver and waits for ongoing ioctls to complete.

Reproduced with KASAN in QEMU on sysfs unbind and PCI hot-unplug. With
this change, the same ioctl returns -ENODEV in both cases.

Fixes: b9873755a6c8 ("misc: Add Nitro Secure Module driver")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/misc/nsm.c | 24 ++++++++----------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/drivers/misc/nsm.c b/drivers/misc/nsm.c
index 94434e3fbe5a..6764940247a5 100644
--- a/drivers/misc/nsm.c
+++ b/drivers/misc/nsm.c
@@ -9,8 +9,6 @@
  * space can use to issue these commands.
  */
 
-#include <linux/file.h>
-#include <linux/fs.h>
 #include <linux/interrupt.h>
 #include <linux/hw_random.h>
 #include <linux/miscdevice.h>
@@ -64,11 +62,6 @@ static const struct virtio_device_id id_table[] = {
 	{ }
 };
 
-static struct nsm *file_to_nsm(struct file *file)
-{
-	return container_of(file->private_data, struct nsm, misc);
-}
-
 static struct nsm *hwrng_to_nsm(struct hwrng *rng)
 {
 	return container_of(rng, struct nsm, hwrng);
@@ -352,11 +345,11 @@ static int nsm_rng_read(struct hwrng *rng, void *data, size_t max, bool wait)
 	return rc;
 }
 
-static long nsm_dev_ioctl(struct file *file, unsigned int cmd,
-	unsigned long arg)
+static long nsm_dev_ioctl(struct miscdevice *misc, struct misc_file *file,
+			  unsigned int cmd, unsigned long arg)
 {
+	struct nsm *nsm = container_of(misc, struct nsm, misc);
 	void __user *argp = u64_to_user_ptr((u64)arg);
-	struct nsm *nsm = file_to_nsm(file);
 	struct nsm_raw raw;
 	int r = 0;
 
@@ -413,10 +406,9 @@ static int nsm_device_init_vq(struct virtio_device *vdev)
 	return 0;
 }
 
-static const struct file_operations nsm_dev_fops = {
-	.owner = THIS_MODULE,
-	.unlocked_ioctl = nsm_dev_ioctl,
-	.compat_ioctl = compat_ptr_ioctl,
+static const struct misc_ops nsm_dev_ops = {
+	.ioctl = nsm_dev_ioctl,
+	.compat_ioctl = misc_compat_ptr_ioctl,
 };
 
 /* Handler for probing the NSM device */
@@ -460,7 +452,7 @@ static int nsm_device_probe(struct virtio_device *vdev)
 	nsm->misc = (struct miscdevice) {
 		.minor	= MISC_DYNAMIC_MINOR,
 		.name	= "nsm",
-		.fops	= &nsm_dev_fops,
+		.ops	= &nsm_dev_ops,
 		.mode	= 0666,
 	};
 
@@ -486,10 +478,10 @@ static void nsm_device_remove(struct virtio_device *vdev)
 {
 	struct nsm *nsm = vdev->priv;
 
+	misc_deregister(&nsm->misc);
 	hwrng_unregister(&nsm->hwrng);
 
 	vdev->config->del_vqs(vdev);
-	misc_deregister(&nsm->misc);
 }
 
 /* NSM device configuration structure */
-- 
2.56.1


