Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742E4606A32E
	for <linux-um@archiver.kernel.org>; Wed, 16 Dec 2026 01:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cUrvXqyh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Az/ei6qj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RBoEIvqx2kzhr6HGBmnT2L1cKmae1c82kbn+de4c6pI=; b=cUrvXqyhNX6/6T
	hKVzsDxZQlzwbELkx+HDzaqEApPl5rORySugzM0IonuacWoIJ5LlGfkQiFF8v7nAl0EWDn7TMPqQ2
	h0eswczpecI1xz98mbV+PSLV7nMUW17nZamTbqme5HATPwu0crBNLaysqnFDxMwl/dxieOiQQumDL
	yCZHwCnkySYNYl8ACwWI7YtBo61j9A13PwP3ZHIVV6Da3CyWMoE7vcjHw4w5pRWQ413TL1MLSSahF
	AJy/gleybsn9Ox2jynfIbgMFHaZJCduP8V+HW6ZnQF65RBNR94CGmiV/Si+PCY6fM0FeH7lxe4zWT
	jvrQOaLpyupbP5bF1TNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqL-0000000C2pN-0uz0;
	Wed, 16 Dec 2026 01:30:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqK-0000000C2oq-0XWp
	for linux-um@lists.infradead.org;
	Wed, 16 Dec 2026 01:30:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3828E612FF;
	Wed, 16 Dec 2026 01:30:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB21F1F00936;
	Wed, 16 Dec 2026 01:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384607;
	bh=RBoEIvqx2kzhr6HGBmnT2L1cKmae1c82kbn+de4c6pI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Az/ei6qjy28Tp/jV9NpWNirSIEz5y5Q/SOjL6fCwzv9qzXeWSY2buzieUG4U/967u
	 KeZzZXyCufAEtZ3ClCRNgdZjM7naKnlXZxIXrlgKC55+Lk+ZIuDbj36ZAMUgbMqj8i
	 FLoKi1LuSnA4ybQ/x/7fUFN4V3rUB8gSUQvLrGqCpIcWGj7+18M++0xlnkygUIcx/U
	 0pxYQZhBOFpopgatIzb2CxaOExqhjLb1k958h9XtqJmaZxVxCWWFPQ0mgQ+7dSAZXr
	 k39DxhBpIziLbG8UWWSwYNZiv0JxdPdtqY6UsrVPJH3c6r4JJK8csrgrMndjXPDL46
	 iAxMJTM0SBNVg==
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
Subject: [PATCH 1/8] char: misc: factor out device lookup
Date: Wed, 16 Dec 2026 02:29:42 +0100
Message-ID: <20261216012953.2904373-2-dakr@kernel.org>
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

Both misc_open() and misc_register() look up a misc device by minor
number. Factor out the common code into misc_find_device().

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/char/misc.c | 44 +++++++++++++++++++++++---------------------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/drivers/char/misc.c b/drivers/char/misc.c
index 726516fb0a3b..532bb93bd8c1 100644
--- a/drivers/char/misc.c
+++ b/drivers/char/misc.c
@@ -115,22 +115,31 @@ static const struct seq_operations misc_seq_ops = {
 };
 #endif
 
+static struct miscdevice *misc_find_device(int minor)
+{
+	struct miscdevice *misc;
+
+	lockdep_assert_held(&misc_mtx);
+
+	list_for_each_entry(misc, &misc_list, list) {
+		if (misc->minor == minor)
+			return misc;
+	}
+	return NULL;
+}
+
 static int misc_open(struct inode *inode, struct file *file)
 {
 	int minor = iminor(inode);
-	struct miscdevice *c = NULL, *iter;
+	struct miscdevice *c;
 	int err = -ENODEV;
 	const struct file_operations *new_fops = NULL;
 
 	mutex_lock(&misc_mtx);
 
-	list_for_each_entry(iter, &misc_list, list) {
-		if (iter->minor != minor)
-			continue;
-		c = iter;
-		new_fops = fops_get(iter->fops);
-		break;
-	}
+	c = misc_find_device(minor);
+	if (c)
+		new_fops = fops_get(c->fops);
 
 	/* Only request module for fixed minor code */
 	if (!new_fops && minor < MISC_DYNAMIC_MINOR) {
@@ -138,13 +147,9 @@ static int misc_open(struct inode *inode, struct file *file)
 		request_module("char-major-%d-%d", MISC_MAJOR, minor);
 		mutex_lock(&misc_mtx);
 
-		list_for_each_entry(iter, &misc_list, list) {
-			if (iter->minor != minor)
-				continue;
-			c = iter;
-			new_fops = fops_get(iter->fops);
-			break;
-		}
+		c = misc_find_device(minor);
+		if (c)
+			new_fops = fops_get(c->fops);
 	}
 
 	if (!new_fops)
@@ -231,14 +236,11 @@ int misc_register(struct miscdevice *misc)
 		}
 		misc->minor = i;
 	} else {
-		struct miscdevice *c;
 		int i;
 
-		list_for_each_entry(c, &misc_list, list) {
-			if (c->minor == misc->minor) {
-				err = -EBUSY;
-				goto out;
-			}
+		if (misc_find_device(misc->minor)) {
+			err = -EBUSY;
+			goto out;
 		}
 
 		i = misc_minor_alloc(misc->minor);
-- 
2.56.1


