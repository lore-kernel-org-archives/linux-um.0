Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB4A606A683
	for <linux-um@archiver.kernel.org>; Wed, 16 Dec 2026 01:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tU3BKV6l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQkWlKKf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+vzlPhvACleE6MLfkuIx9Y/XfSAJoB4Cw+ppvHp37T0=; b=tU3BKV6lG+U+/5
	GJ5Sf5GclncVQMfBxSPHLD6nHUsFjKnYn3ohVqBC+0fM06CdkWJ81fts7atiLqYw7Vdeck3/SWwnT
	QCSOLmAvG2SejlIfrEfOIWsTqR/O2Q9NrDAXwr8+5N1cZeV6pITwoeKuBEGo/0E2HmuK6NUJE4e7w
	5+R57XqSWmLPTwVfe1afIbUI88P09l2mvU42FxhBbtDhE0F+90YlAboZ/f4OH5br8vs+fB34QvBJ3
	adRh5IrYjWfUBPpPhpHye86+5D5Ce66tBDjYHQMlVpA18uwyxhLMK+o9gyAE+yRgCgBsPBjR8EOI3
	Gu5YWg8uAuFcVtCtW/rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqV-0000000C2vx-3LlV;
	Wed, 16 Dec 2026 01:30:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqT-0000000C2uo-3aIm
	for linux-um@lists.infradead.org;
	Wed, 16 Dec 2026 01:30:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72896454CC;
	Wed, 16 Dec 2026 01:30:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319841F01562;
	Wed, 16 Dec 2026 01:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384617;
	bh=+vzlPhvACleE6MLfkuIx9Y/XfSAJoB4Cw+ppvHp37T0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hQkWlKKfXlbqwzyI/I7CURlegPrwkZGxlcEkv+WzPkNn33QWVBHpyv0GNVVF0t5Xk
	 okgYg1C6i/ekOGbP2fQ8WT0IMao6HfHVt7JohJ/diYt7xerENu3MeB9N/OG+RFsIYe
	 e/oZlUA0MYDLEjAeg61z8iTrJDf/C7wUYvK3bKSjMY+t929A+3MeilXOTFqVY5o9Cw
	 WLrDbRLh4GGH0GX4BdDsUattQHR7qs7r6QD+Fs11JO5mPDbUEeY1IytaNgK5tEAJF/
	 vCGxWl3+wDwY7YckXy56lnjGlCQfuNSx74iCRoYquxZrOQGEgyg1DkcfzrRMw50jR3
	 y/ZxhajNZZiGw==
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
Subject: [PATCH 5/8] char: misc: synchronize file operations with misc_deregister()
Date: Wed, 16 Dec 2026 02:29:46 +0100
Message-ID: <20261216012953.2904373-6-dakr@kernel.org>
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

Currently, users of miscdevice can still receive file operations
callbacks for open files after misc_deregister() has returned.

For drivers registering a misc device in probe() and deregistering it
in remove(), this means that they can still receive callbacks after
the underlying bus device has been unbound from the driver. At this
point, device resources (e.g. those managed by devres) may already
have been released.

Since misc_open() installs the driver's file operations directly, it
is up to the individual drivers to take care of the required
synchronization.

Thus, introduce struct misc_ops to provide this synchronization
generically in the misc core.

For drivers making use of struct misc_ops, misc_deregister() stops
forwarding file operations to the driver, waits for ongoing callbacks to
complete and calls ->close() for the remaining open files.

Drivers can release their device resources once misc_deregister() has
returned, irrespective of when userspace closes the corresponding files.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 Documentation/driver-api/misc_devices.rst |   3 +
 drivers/char/misc.c                       | 271 ++++++++++++++++++----
 include/linux/miscdevice.h                |  50 ++++
 3 files changed, 281 insertions(+), 43 deletions(-)

diff --git a/Documentation/driver-api/misc_devices.rst b/Documentation/driver-api/misc_devices.rst
index c7ee7b02ba88..5da68d12c53e 100644
--- a/Documentation/driver-api/misc_devices.rst
+++ b/Documentation/driver-api/misc_devices.rst
@@ -3,3 +3,6 @@ Miscellaneous Devices
 
 .. kernel-doc:: drivers/char/misc.c
    :export:
+
+.. kernel-doc:: include/linux/miscdevice.h
+   :identifiers: misc_file misc_ops
diff --git a/drivers/char/misc.c b/drivers/char/misc.c
index c95fbdeb85ed..d1f6f3c1f869 100644
--- a/drivers/char/misc.c
+++ b/drivers/char/misc.c
@@ -51,6 +51,7 @@
 #include <linux/kmod.h>
 #include <linux/gfp.h>
 #include <linux/slab.h>
+#include <linux/revocable.h>
 
 /*
  * Core-owned class device. The driver owns the registration descriptor and
@@ -60,6 +61,11 @@
 struct misc_device {
 	struct device dev;
 	struct miscdevice *reg_desc;
+	struct revocable revocable;
+	struct {
+		struct list_head list;
+		struct mutex lock;
+	} files;
 };
 
 /*
@@ -128,6 +134,115 @@ static const struct seq_operations misc_seq_ops = {
 };
 #endif
 
+static void misc_file_init(struct misc_file *mfile, struct misc_device *mdev,
+			   struct file *file)
+{
+	mfile->file = file;
+	mfile->mdev = mdev;
+	INIT_LIST_HEAD(&mfile->list);
+	kref_init(&mfile->kref);
+}
+
+static void misc_file_get(struct misc_file *file)
+{
+	kref_get(&file->kref);
+}
+
+static void misc_file_release(struct kref *kref)
+{
+	struct misc_file *file = container_of(kref, struct misc_file, kref);
+
+	put_device(&file->mdev->dev);
+	kfree(file);
+}
+
+static void misc_file_put(struct misc_file *file)
+{
+	kref_put(&file->kref, misc_file_release);
+}
+
+static void misc_file_close(struct miscdevice *misc, struct misc_file *file)
+{
+	file->file = NULL;
+
+	if (misc->ops->close)
+		misc->ops->close(misc, file);
+
+	file->driver_priv = NULL;
+}
+
+static int misc_release(struct inode *inode, struct file *file)
+{
+	struct misc_file *mfile = file->private_data;
+	struct misc_device *mdev = mfile->mdev;
+	struct miscdevice *misc;
+
+	revocable_try_access_or_skip_scoped(&mdev->revocable, misc) {
+		scoped_guard(mutex, &mdev->files.lock)
+			list_del_init(&mfile->list);
+
+		misc_file_close(misc, mfile);
+		misc_file_put(mfile);
+	}
+
+	file->private_data = NULL;
+	misc_file_put(mfile);
+
+	return 0;
+}
+
+static const struct file_operations misc_file_fops = {
+	.owner		= THIS_MODULE,
+	.release	= misc_release,
+};
+
+static int __misc_open_legacy(struct inode *inode, struct file *file,
+			      struct miscdevice *misc,
+			      const struct file_operations *fops)
+{
+	lockdep_assert_held(&misc_mtx);
+
+	file->private_data = misc;
+	replace_fops(file, fops);
+	return file->f_op->open ? file->f_op->open(inode, file) : 0;
+}
+
+static int __misc_open(struct misc_device *mdev, struct file *file)
+{
+	struct miscdevice *misc;
+	struct misc_file *mfile;
+	int ret = -ENODEV;
+
+	mfile = kzalloc_obj(*mfile, GFP_KERNEL_ACCOUNT);
+	if (!mfile) {
+		put_device(&mdev->dev);
+		return -ENOMEM;
+	}
+
+	/* mfile takes ownership of the device reference acquired by misc_try_open(). */
+	misc_file_init(mfile, mdev, file);
+
+	revocable_try_access_or_skip_scoped(&mdev->revocable, misc) {
+		file->private_data = mfile;
+		replace_fops(file, fops_get(&misc_file_fops));
+
+		ret = misc->ops->open ? misc->ops->open(misc, mfile) : 0;
+		if (!ret) {
+			guard(mutex)(&mdev->files.lock);
+
+			misc_file_get(mfile);
+			list_add_tail(&mfile->list, &mdev->files.list);
+			return 0;
+		}
+	}
+
+	/* VFS does not call release when open fails. */
+	file->private_data = NULL;
+	misc_file_put(mfile);
+
+	return ret;
+}
+
 static struct miscdevice *misc_find_device(int minor)
 {
 	struct miscdevice *misc;
@@ -141,47 +256,57 @@ static struct miscdevice *misc_find_device(int minor)
 	return NULL;
 }
 
-static int misc_open(struct inode *inode, struct file *file)
+/* Return 1 if no interface was acquired, 0 on success, or a negative errno. */
+static int misc_try_open(struct inode *inode, struct file *file)
 {
-	int minor = iminor(inode);
-	struct miscdevice *c;
-	int err = -ENODEV;
-	const struct file_operations *new_fops = NULL;
+	struct misc_device *mdev;
 
-	mutex_lock(&misc_mtx);
+	scoped_guard(mutex, &misc_mtx) {
+		struct miscdevice *misc = misc_find_device(iminor(inode));
 
-	c = misc_find_device(minor);
-	if (c)
-		new_fops = fops_get(c->fops);
+		if (!misc)
+			return 1;
 
-	/* Only request module for fixed minor code */
-	if (!new_fops && minor < MISC_DYNAMIC_MINOR) {
-		mutex_unlock(&misc_mtx);
-		request_module("char-major-%d-%d", MISC_MAJOR, minor);
-		mutex_lock(&misc_mtx);
+		if (!misc->ops) {
+			const struct file_operations *fops = fops_get(misc->fops);
 
-		c = misc_find_device(minor);
-		if (c)
-			new_fops = fops_get(c->fops);
+			if (!fops)
+				return 1;
+
+			return __misc_open_legacy(inode, file, misc, fops);
+		}
+		mdev = container_of(misc->this_device, struct misc_device, dev);
+
+		/*
+		 * Keep mdev and its revocable state alive after dropping misc_mtx.
+		 * __misc_open() transfers this reference to the file on success
+		 * or drops it on failure.
+		 */
+		get_device(&mdev->dev);
 	}
 
-	if (!new_fops)
-		goto fail;
+	return __misc_open(mdev, file);
+}
 
-	/*
-	 * Place the miscdevice in the file's
-	 * private_data so it can be used by the
-	 * file operations, including f_op->open below
-	 */
-	file->private_data = c;
+static int misc_open(struct inode *inode, struct file *file)
+{
+	int minor = iminor(inode);
+	int ret;
 
-	err = 0;
-	replace_fops(file, new_fops);
-	if (file->f_op->open)
-		err = file->f_op->open(inode, file);
-fail:
-	mutex_unlock(&misc_mtx);
-	return err;
+	ret = misc_try_open(inode, file);
+	if (ret != 1)
+		return ret;
+
+	/* Only fixed minors have module aliases before registration. */
+	if (minor < MISC_DYNAMIC_MINOR) {
+		request_module("char-major-%d-%d", MISC_MAJOR, minor);
+
+		ret = misc_try_open(inode, file);
+		if (ret != 1)
+			return ret;
+	}
+
+	return -ENODEV;
 }
 
 static char *misc_devnode(const struct device *dev, umode_t *mode)
@@ -201,10 +326,19 @@ static const struct class misc_class = {
 	.devnode	= misc_devnode,
 };
 
+static void misc_device_release_legacy(struct device *dev)
+{
+	struct misc_device *mdev = container_of(dev, struct misc_device, dev);
+
+	kfree(mdev);
+}
+
 static void misc_device_release(struct device *dev)
 {
 	struct misc_device *mdev = container_of(dev, struct misc_device, dev);
 
+	revocable_destroy(&mdev->revocable);
+	mutex_destroy(&mdev->files.lock);
 	kfree(mdev);
 }
 
@@ -217,13 +351,23 @@ static struct device *misc_device_create(struct miscdevice *misc)
 	if (!mdev)
 		return ERR_PTR(-ENOMEM);
 
+	if (misc->ops) {
+		err = revocable_init(&mdev->revocable, misc);
+		if (err) {
+			kfree(mdev);
+			return ERR_PTR(err);
+		}
+		mutex_init(&mdev->files.lock);
+		INIT_LIST_HEAD(&mdev->files.list);
+	}
+
 	mdev->reg_desc = misc;
 	device_initialize(&mdev->dev);
 	mdev->dev.devt = MKDEV(MISC_MAJOR, misc->minor);
 	mdev->dev.class = &misc_class;
 	mdev->dev.parent = misc->parent;
 	mdev->dev.groups = misc->groups;
-	mdev->dev.release = misc_device_release;
+	mdev->dev.release = misc->ops ? misc_device_release : misc_device_release_legacy;
 	dev_set_drvdata(&mdev->dev, misc);
 
 	err = dev_set_name(&mdev->dev, "%s", misc->name);
@@ -262,17 +406,21 @@ static const struct file_operations misc_fops = {
  *	other references to it remain. Such references do not extend the
  *	lifetime of @misc or the driver's resources.
  *
- *	By default, an open() syscall to the device sets file->private_data
- *	to point to @misc. Drivers don't need open in fops for this.
+ *	Drivers may supply either ops or fops, but not both. With ops, the
+ *	core owns file->private_data and passes a struct misc_file to the
+ *	driver callbacks. With fops, file->private_data initially points to
+ *	@misc and the driver may replace it. A device with neither interface
+ *	may still be registered for its sysfs attributes.
  *
- *	A zero is returned on success and a negative errno code for
- *	failure.
+ *	Return: 0 on success or a negative errno on failure.
  */
-
 int misc_register(struct miscdevice *misc)
 {
 	int err = 0;
 
+	if (misc->ops && misc->fops)
+		return -EINVAL;
+
 	if (misc->minor > MISC_DYNAMIC_MINOR) {
 		pr_err("Invalid fixed minor %d for miscdevice '%s'\n",
 		       misc->minor, misc->name);
@@ -324,21 +472,58 @@ int misc_register(struct miscdevice *misc)
 }
 EXPORT_SYMBOL(misc_register);
 
+static void misc_device_revoke(struct misc_device *mdev)
+{
+	struct miscdevice *misc = mdev->reg_desc;
+	struct misc_file *mfile, *next;
+
+	revocable_revoke(&mdev->revocable);
+
+	/* Revocation drained all opens and releases that can modify the list. */
+	list_for_each_entry_safe(mfile, next, &mdev->files.list, list) {
+		list_del_init(&mfile->list);
+		misc_file_close(misc, mfile);
+		misc_file_put(mfile);
+	}
+}
+
 /**
  *	misc_deregister - unregister a miscellaneous device
  *	@misc: device to unregister
  *
  *	Unregister a miscellaneous device that was previously
  *	successfully registered with misc_register().
+ *
+ *	For devices using ops, stop new callback entry, wait for callbacks
+ *	already running, and close remaining file contexts before returning.
+ *	Open file descriptions may outlive the registration; their final
+ *	release then only frees core-owned state. Drivers must keep resources
+ *	used by callbacks valid until this function returns.
  */
-
 void misc_deregister(struct miscdevice *misc)
 {
-	mutex_lock(&misc_mtx);
-	list_del_init(&misc->list);
-	device_unregister(misc->this_device);
+	struct misc_device *mdev = container_of(misc->this_device,
+						struct misc_device,
+						dev);
+
+	scoped_guard(mutex, &misc_mtx) {
+		list_del_init(&misc->list);
+
+		/* Keep legacy teardown under misc_mtx. */
+		if (!misc->ops) {
+			device_unregister(misc->this_device);
+			misc_minor_free_and_reset(misc);
+			return;
+		}
+	}
+	misc_device_revoke(mdev);
+
+	device_del(&mdev->dev);
+	mdev->reg_desc = NULL;
+	dev_set_drvdata(&mdev->dev, NULL);
+	put_device(&mdev->dev);
+
 	misc_minor_free_and_reset(misc);
-	mutex_unlock(&misc_mtx);
 }
 EXPORT_SYMBOL(misc_deregister);
 
diff --git a/include/linux/miscdevice.h b/include/linux/miscdevice.h
index fa9000f68523..d8eaf0096740 100644
--- a/include/linux/miscdevice.h
+++ b/include/linux/miscdevice.h
@@ -3,6 +3,7 @@
 #define _LINUX_MISCDEVICE_H
 #include <linux/major.h>
 #include <linux/list.h>
+#include <linux/kref.h>
 #include <linux/types.h>
 #include <linux/device.h>
 
@@ -81,6 +82,10 @@
  */
 #define MISC_DYNAMIC_MINOR	255
 
+struct file;
+struct misc_device;
+struct misc_ops;
+
 struct miscdevice {
 	int minor;
 	const char *name;
@@ -91,6 +96,51 @@ struct miscdevice {
 	const struct attribute_group **groups;
 	const char *nodename;
 	umode_t mode;
+	const struct misc_ops *ops;
+};
+
+/**
+ * struct misc_file - core-owned per-open context for misc_ops
+ * @file: Borrowed VFS file, valid during open and always %NULL during close.
+ * @driver_priv: Per-open driver data, initialized by open and released by close.
+ * @mdev: Core-owned reference to the misc class device.
+ *
+ * The reference to @mdev does not extend the lifetime of the registration
+ * descriptor or its resources. The core owns @file->private_data and @file->f_op;
+ * drivers store their per-open data in @driver_priv. Only @driver_priv may be
+ * modified by the driver.
+ */
+struct misc_file {
+	struct file *file;
+	void *driver_priv;
+	struct misc_device *mdev;
+
+	/* private: */
+	struct list_head list;
+	struct kref kref;
+};
+
+/**
+ * struct misc_ops - driver callbacks for core-managed misc files
+ * @open: Optional callback to initialize per-open driver data. Return zero on
+ *	success or a negative errno on failure. A failed open must unwind its own
+ *	state; close is not called on failure.
+ * @close: Optional callback to release per-open driver data. Called once after
+ *	@open succeeds, or if @open is omitted, on final file release or device
+ *	deregistration, whichever happens first. The VFS file may already
+ *	have been released.
+ *
+ * The driver must keep the registration descriptor valid at least until
+ * misc_deregister() returns. No driver callbacks run after it returns.
+ * Module exit must deregister devices before releasing callback resources;
+ * open files do not pin the driver module.
+ * Callbacks may run concurrently; drivers must serialize access to shared state.
+ * Callbacks must not synchronously deregister their own device or wait for
+ * another callback on that device to complete.
+ */
+struct misc_ops {
+	int (*open)(struct miscdevice *reg_desc, struct misc_file *file);
+	void (*close)(struct miscdevice *reg_desc, struct misc_file *file);
 };
 
 extern int misc_register(struct miscdevice *misc);
-- 
2.56.1


