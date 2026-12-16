Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C067606A688
	for <linux-um@archiver.kernel.org>; Wed, 16 Dec 2026 01:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F2frL8yk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clhKnJtk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hgULxr07D6OPDr9oSqs87SlV4D/raNaHZRCDQ6DmUF8=; b=F2frL8ykyrvZAb
	hMiIKl8/b9WBVsXWh0K4H1vU1KjufafXykR/18PsXq30/8PirahVvCZ7NCPyQAtMZy1eYC72nxxz/
	UPiR4F+Dsc7c7LMyMdDPRbWD8hmqM0//0re8p0EsbYhRz6kvwwjSiQ7cOkt8Sa4eftKMg7Aa8C4GH
	Gv1l7rCmGoXc4J+LU4gbxRh4+NOURDmaraaqbYlw+XyZrPXZ3+2LN1X15tr6XBoG42mpnLSz9i+ed
	Lpi3le2xZtSa7IbftF41e8Kr2RfEmaaMJoQfmut4TTXXr4Zc1e4FK8jk8vEekeFr5UqLj66a80sJP
	5oEMsgFTedSy8boBF8aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqP-0000000C2rw-1K0U;
	Wed, 16 Dec 2026 01:30:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqO-0000000C2rF-2GQh
	for linux-um@lists.infradead.org;
	Wed, 16 Dec 2026 01:30:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D22742A2D;
	Wed, 16 Dec 2026 01:30:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1381F01562;
	Wed, 16 Dec 2026 01:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384612;
	bh=hgULxr07D6OPDr9oSqs87SlV4D/raNaHZRCDQ6DmUF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=clhKnJtkLL5tm4k72Oiba9hPNdmW3vVv17WTaQWo2Sd7DSSWq3Dzcd8mY7aO1qxKn
	 hc2ZiwQhOlV1oweIi9ZNn+RMWCexGBWndY6kh56EXiRMLNvdSZiyIEXDdvJap0JBZS
	 zOB3K/EcnYPIX8B6TmkzNgyt+nu+ZHGA0rCFVtzKfxy0HSEWREgZKD/YCmsFA5SBCu
	 Vj1vL5Dw9ylDMB6RoPvW1eUVyMIq0vr5QzmiEettAM8tYS7NLVzPKRfOXaXXN5wsqK
	 Jm1e2TYJGSQ8rQldHGVk48yRSRQPqX4Vg5WNDUXTIt+9+Nw+1et5YIsF4HaXr55IjG
	 Le8ZCwuqEITYw==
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
Subject: [PATCH 3/8] char: misc: factor out minor cleanup
Date: Wed, 16 Dec 2026 02:29:44 +0100
Message-ID: <20261216012953.2904373-4-dakr@kernel.org>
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

Use misc_minor_free_and_reset() on registration failure and during
deregistration. Dynamic minors are always above MISC_DYNAMIC_MINOR, so
the allocated minor tells us whether to reset it.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/char/misc.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/char/misc.c b/drivers/char/misc.c
index 0d91539c11d5..c95fbdeb85ed 100644
--- a/drivers/char/misc.c
+++ b/drivers/char/misc.c
@@ -87,9 +87,11 @@ static int misc_minor_alloc(int minor)
 	return ret;
 }
 
-static void misc_minor_free(int minor)
+static void misc_minor_free_and_reset(struct miscdevice *misc)
 {
-	ida_free(&misc_minors_ida, minor);
+	ida_free(&misc_minors_ida, misc->minor);
+	if (misc->minor > MISC_DYNAMIC_MINOR)
+		misc->minor = MISC_DYNAMIC_MINOR;
 }
 
 #ifdef CONFIG_PROC_FS
@@ -270,7 +272,6 @@ static const struct file_operations misc_fops = {
 int misc_register(struct miscdevice *misc)
 {
 	int err = 0;
-	bool is_dynamic = (misc->minor == MISC_DYNAMIC_MINOR);
 
 	if (misc->minor > MISC_DYNAMIC_MINOR) {
 		pr_err("Invalid fixed minor %d for miscdevice '%s'\n",
@@ -282,7 +283,7 @@ int misc_register(struct miscdevice *misc)
 
 	mutex_lock(&misc_mtx);
 
-	if (is_dynamic) {
+	if (misc->minor == MISC_DYNAMIC_MINOR) {
 		int i = misc_minor_alloc(misc->minor);
 
 		if (i < 0) {
@@ -307,10 +308,7 @@ int misc_register(struct miscdevice *misc)
 
 	misc->this_device = misc_device_create(misc);
 	if (IS_ERR(misc->this_device)) {
-		misc_minor_free(misc->minor);
-		if (is_dynamic) {
-			misc->minor = MISC_DYNAMIC_MINOR;
-		}
+		misc_minor_free_and_reset(misc);
 		err = PTR_ERR(misc->this_device);
 		goto out;
 	}
@@ -339,9 +337,7 @@ void misc_deregister(struct miscdevice *misc)
 	mutex_lock(&misc_mtx);
 	list_del_init(&misc->list);
 	device_unregister(misc->this_device);
-	misc_minor_free(misc->minor);
-	if (misc->minor > MISC_DYNAMIC_MINOR)
-		misc->minor = MISC_DYNAMIC_MINOR;
+	misc_minor_free_and_reset(misc);
 	mutex_unlock(&misc_mtx);
 }
 EXPORT_SYMBOL(misc_deregister);
-- 
2.56.1


