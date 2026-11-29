Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9429B606A31C
	for <linux-um@archiver.kernel.org>; Sun, 29 Nov 2026 21:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UDgUvKUP;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=G7iXclfu;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hVn3aGmI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Content-Type:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C7sWl1wG48MQ07r4zoW2vh68HNiuHxVXcgb2L1fNbYE=; b=UDgUvKUPlfmLo/49CezlyNM67N
	4ZMzReP/8XmBXiS5Y3qLpRuCygbsluCjr5fQ0xOZIWYFcy5tg62Rys7sD0XO9QlZ5At9/9n1AIUzi
	zzAvMNwqD99geQRLuVe7bXAzDFWuKJfDPDruJE0VayGS/pTmMpsNyn4aww3d6kyg4JAYc3IPtpOw7
	mc5rbxbpTO1AWdeam1zts8gM/+Hh9r3SXXzAddyZlSGqTOFdjMzI/DWs1hYw1pljH4qR8VRhezGVb
	X7BbbnAw7C8QNxLhwDaPdJaxlEWZBnZz+UffbI235sJatnAB3F7XpEhU4bynPzkhRG+uYIvhCFDNq
	GsmAI6lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmWh-00000002VnR-1OIm;
	Sun, 29 Nov 2026 21:33:39 +0000
Received: from fhigh-b4-smtp.messagingengine.com ([202.12.124.155])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmWe-00000002VmJ-1Dag
	for linux-um@lists.infradead.org;
	Sun, 29 Nov 2026 21:33:38 +0000
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id ACEAB7A036B
	for <linux-um@lists.infradead.org>; Sun, 29 Nov 2026 16:33:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Sun, 29 Nov 2026 16:33:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1795988014;
	 x=1796074414; bh=C7sWl1wG48MQ07r4zoW2vh68HNiuHxVXcgb2L1fNbYE=; b=
	G7iXclfuxafn2XpOV7Dbq//G6XLWNFf9KZCBRsZBP5sBVfdZaV+V04YXxaUzg+UC
	ud7rdtiaUPa62odMMcuGEqlU5WB/N1Jo9xzJItdWmCGW1McWkLsBePeKYSP2MfLe
	kxm9BNoDMuv+HzgsYTYgHgaPJLaUIitNZL31dmeVX+9wPEO3W4MiTcHpCeAzPX4t
	B2OwlpeCEXvtK17kKxvXd0vGJl6sKoWWfn71SQHilJP2oCLiBZ4T2bQYmpcYWYje
	/AxM3y+IewPuNuP3+iunzm5vgkfb/lR5rZ8vcVd538p7GBQyhx4xuJnyUzvsKi7x
	ukkcAq9nZZyy9JusBLEUpA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1795988014; x=1796074414; bh=C
	7sWl1wG48MQ07r4zoW2vh68HNiuHxVXcgb2L1fNbYE=; b=hVn3aGmI5ipPSdOsY
	VdTqZQG3BeErfzqucSePrHU/4Dxl22bhsjI/nacPi6fjnZw1JkJSn1Xr6qu0d61o
	BN6qEAQPiKHcaWe3f0PvAgHk94wj0YuBCOjD89QZgmG5XpfCDHnZcbkrjm43Ie5e
	vSM3TRt6YRgflgJVodOdCVkDXAh852KWyyR6p600mxgva+38yJe4O2WPhCIN3TB2
	nxXuvvWamy+KRTy40XXeHQw/FaYphTJoX/tvnxDLyzUbU4OR0Z5CXEMcV0x4HvC8
	uBesEe79jynS7T3O4PlqIr6jIlJ19nJFo6o5bViPLG0yhWi4i14mfu/4hkpkUMA0
	Y4CEg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795988014; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LXVtQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm3:rsa-sha256:i4Mg3E1QcUi7jlvQDmkXm2mF+xA6LDjUSdkgoTVXMrclIgU
	FV3iHz+oZ+I2ClCov+yQxVtVszRJvf9IsuKhjId/ngRFHcZNhUvmO3sdAPOS7s1w
	IoDbb/NWJ/juiLXrM3mBqztxm4Vdawrha0x2DcWJr1jNbfxhNRquwjqDtn5PBS4U
	Z0DIBkLQU8hWwnhr/xDc9nDFY4UhQDfIZQXWyfHZ7Gya8mdG+ZAV687eDtca8Cqd
	x/7qB+gpkF5onQ2/yQPbCxmGbhPh9f/bh1YNoF/V+ixeS7AEmJimno/oRvYOKiuR
	JahGA55KOWhaUEjufh9Rz+HIhykIQQdKADU52pA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:EGRior0Lbv4Qc8wjlq86jPSQZMfg5nX/Ts4WAMtSm6I=:Xd1WqezOWR4RGPff0oXZeRAR/TSzcmc9gClT/ovY9uY=;
X-ME-Sender: <xms:LpoMa9rr1Kk4HE3mzU2NltegMoCo9y7J8GlPgcRETmPI_EXhkkysmw>
    <xme:LpoMa2mlaSlmmWpsdqKQPqcaviTQeB7z9XpPCBuKFp_UT15ZVtultq5zRuvk3KBkB
    3ld6eRQTeosjsBwkE1mF9i-8QBh6JTE2ZSii2zbA_FHdyiSLw>
X-ME-Received: <xmr:LpoMa_QVU8mcdvURYr5ZcOlm4KLE4VyN2B4TiaI7KB_FWPFZ4CI7JHdc3f-EVXFQNucl1C_g2JPF7htmh5cS7Govz_mwVYg>
X-ME-Proxy-Cause: dmFkZTGfp+6UBLGiiDzhhvWZmQgOIh1cOq5mJlXMIt9t8f7mgPkw9O54UqDYx8m+G8xM/o
    Glp6CyspmZznXyFFGTCiv0+krGDh55+K3LA9NTcd2lLQv7PKNzaQhv27TLlWxE8jja9yt/
    eWlUFkLA5Mr6taIlfz0dk/M2LK2EBEcXYVypLDPkiTTWLeGvj4LSG0FLNy+RdJxiQyRXZn
    Wtdviy/lwLA5MUDNqsONoZ0BA3L1qr3jXexL1MpEbyY/vX4FIEohn710ZVd5tExKi7b4rL
    GDdjuLOQekOyngfsMy6xhvW4PC8qoH2NEz/5pIsvLOSQuF+h6FUmbTSUtapjYLQKLuF1Cy
    Lej1+JzucpDtiL30zGnIrzNnfoJlKtn5z0qMA0B0JOl+T958LYQLid/oCnooLiUn6VyEm0
    aTOidzxQMZhugl3smenzkU4JYnPjrRi9zrWDJYvhSfc/X8lSioRtR5avpE4EGEx4OpQBAW
    V1uDT+HSOQH/Zxgxl7yOKAJ+X/G5eBybNgi/o73HGG5KKIcQAW/dxi/Kvln7ZEHmEa4S0m
    0NDzPqkpH4vZ3P/lhfvXE5NrR4s/V+gtlq4WzJGsgyKHxhI+iC2f88+N+W9+6JfjXjJU6i
    FvcUZwYhwwPd/Eu1hsyizRnQdIjFTKgTWJOLym3/gR9U/RYsMvhuJRgUVLFA
X-ME-Proxy: <xmx:LpoMawDJv1eQkQKpkzEWh8sTyEnCbGDhdnPX03tIPU3TMq49yxoclA>
    <xmx:LpoMa3qJnRE5xGm6lijcDYf9k8YYy_Yxnu7JAlAuLARlD1kvFtO63w>
    <xmx:LpoMa2j84A4lrrKX9cMK5k8tegjkqNEYcZqw53R47o9chDqoPCOGQg>
    <xmx:LpoMa8wwvYtgEeQyjb2-Sc4hR1U1YW6G9KGD3V-d9gfhW_-7mpbXMg>
    <xmx:LpoMa8ESQvoEt1SjrHjMH_XbfT3W8aBpWqu5o9ab7khhioOuKTzu85sh>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 16:33:29 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	coda@cs.cmu.edu,
	Jan Kara <jack@suse.cz>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jeff Layton <jlayton@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-kernel@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-fsdevel@vger.kernel.org,
	linux-um@lists.infradead.org,
	linux-afs@lists.infradead.org
Subject: [PATCH v4 2/8] hostfs: don't d_drop() before d_splice_alias() in hostfs_mkdir()
Date: Mon, 30 Nov 2026 08:21:38 +1100
Message-ID: <20261129213259.2837044-3-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261129213259.2837044-1-neilb@ownmail.net>
References: <20261129213259.2837044-1-neilb@ownmail.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_133336_398108_2F3FA1AA 
X-CRM114-Status: UNSURE (   8.92  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-um@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-um.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-um/>
List-Post: <mailto:linux-um@lists.infradead.org>
List-Help: <mailto:linux-um-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-um>,
 <mailto:linux-um-request@lists.infradead.org?subject=subscribe>
Reply-To: NeilBrown <neil@brown.name>
Sender: "linux-um" <linux-um-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: NeilBrown <neil@brown.name>

hostfs_mkdir() uses d_drop() and d_splice_alias() to ensure it has the
right dentry after a mkdir.
d_drop() is no longer needed here and will cause problem for future
changes to directory locking.  So remove the d_drop().

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/hostfs/hostfs_kern.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/fs/hostfs/hostfs_kern.c b/fs/hostfs/hostfs_kern.c
index 613146e76dec..7cf25c29cb78 100644
--- a/fs/hostfs/hostfs_kern.c
+++ b/fs/hostfs/hostfs_kern.c
@@ -700,7 +700,6 @@ static struct dentry *hostfs_mkdir(const struct mnt_idmap *idmap, struct inode *
 		dentry = ERR_PTR(err);
 	} else {
 		inode = hostfs_iget(dentry->d_sb, file);
-		d_drop(dentry);
 		dentry = d_splice_alias(inode, dentry);
 	}
 	__putname(file);
-- 
2.50.0.107.gf914562f5916.dirty


