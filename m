Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87EA7606A31C
	for <linux-um@archiver.kernel.org>; Mon, 30 Nov 2026 06:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QRB3UemU;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XUfvc9n6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ghQAxOWtT4zdOXkw9hx20JkII1Fr/+5zaH9UbO00t8k=; b=QRB3UemU6xY9y0vZR8i6biSGRW
	XnYHo7RkDrDXbTBNWqU1/J+ArFLe/n6NKSz9eqOEmvX+QZ2MMIhRvbW7GslvYa/4MuhEzxTqGmb5h
	B/aC9glsCaj3/VjfQrM27WO9C/L2YRTLZI6gN4l/iVIrJBMg38M9NtWeqT8TFiBro1MySrVQPMgWM
	oedeNYbZ8LWNs1s9+/+1dcfI5usGv/LymLUiA//kaeg3oTXxmz1vWt33ppMPeW4UA7VnImX7Dfqpp
	jEuRyaLyFU1UZcU6CBx63bMPdW6G0RHnXCYC6E8EG7tvYv2vVlE9pVMw/VZPFqao9RCmU4DNQzTMm
	VhC+T1YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuyn-00000003REO-16oz;
	Mon, 30 Nov 2026 06:35:13 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuyi-00000003RCq-1ftf
	for linux-um@lists.infradead.org;
	Mon, 30 Nov 2026 06:35:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=gh
	QAxOWtT4zdOXkw9hx20JkII1Fr/+5zaH9UbO00t8k=; b=XUfvc9n6+f8sYtkj2U
	GoL4oBOey9jvMjT+VSUvCJUzISb04Wpf9u/k1uYl9kGFV3uLhejAZzZPswU2dJF3
	BVpGYjRM7Y1u/b2cm4CJ9hLqEtm241+fcMP3kISUA/W9qWYk4SIb8Aaa9ZSbzkBs
	vlbwt6OqU4Z2DIhH+mJu9ebWE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgA356URGQ1rakLnIw--.1306S2;
	Mon, 30 Nov 2026 14:34:58 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: richard@nod.at,
	nton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net
Cc: linux-um@lists.infradead.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] um: close socket file descriptor in port_accept
Date: Mon, 30 Nov 2026 14:34:54 +0800
Message-Id: <20261130063454.2279244-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgA356URGQ1rakLnIw--.1306S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtrWUtr1xXr1xtryfCFW8Xrb_yoWDGFcEkw
	1Ikw4DZr95Zr4Iyw1YkwnxurW5u3WjgF1fXw4rtrya9wnxAFW29FsIqa4DXF1UZw47Xrn8
	W34xZa13AF17JjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUtCztUUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RJoCGsNGRJoogAA34
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_223510_118929_BDBEBD30 
X-CRM114-Status: UNSURE (   7.26  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

port_connection() creates a socket pair. If the allocation of
the connection structure or um_request_irq() fails, port_accept()
misses closing the socket pair, causing a descriptor leak.

Fix this by shutting down and closing both socket descriptors.

Found it by a self-developed static analysis tool and compile-
test passed.

Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 arch/um/drivers/port_kern.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/um/drivers/port_kern.c b/arch/um/drivers/port_kern.c
index 7b3ff4af1db6..b8e063f29e37 100644
--- a/arch/um/drivers/port_kern.c
+++ b/arch/um/drivers/port_kern.c
@@ -118,6 +118,10 @@ static int port_accept(struct port_list *port)
  out_free:
 	kfree(conn);
  out_close:
+	os_shutdown_socket(socket[0], 1, 1);
+	os_close_file(socket[0]);
+	os_shutdown_socket(socket[1], 1, 1);
+	os_close_file(socket[1]);
 	os_close_file(fd);
 	os_kill_process(pid, 1);
  out:
-- 
2.25.1


