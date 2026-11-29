Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3AB606A31C
	for <linux-um@archiver.kernel.org>; Sun, 29 Nov 2026 21:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iz4Vwu1V;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=KG672141;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=knIatpUS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Content-Type:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hTDiL9KE2Pty9xgTcsPE2QaWbmlc5RCehz3wp54fN4w=; b=iz4Vwu1VRVyX8XTd4r//DcR5Wp
	YeCdGnUqOmjTxlc4/YoMk0ySxxhperKxtTh1co/TD3iKWJ+nxCCkIPUmr32A3nTD+YLzCmpj7tmHr
	pryShDRr1vKedOUBeikkUEbzTMiXy4P5XuAz2KsozU05tlrpv0Bh1AwuAgw2PNAmq1pbqsFOmLys6
	qDhznrPS7RhYfdOET3fmN078ZO5gO1OqXqimobGTiY0AoXmoeSflzexHiY+/PrBnDJT7wY07G9U90
	s8QKxE7Qqr88fksAT4Mf5xgZ7ptea1ox6RGOtZ4b9NDWuLU49DDLDZ8rty+KaYPsf2h77SpofDjEn
	1/I9rO8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmXI-00000002Vy7-2u8l;
	Sun, 29 Nov 2026 21:34:16 +0000
Received: from fout-b3-smtp.messagingengine.com ([202.12.124.146])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmXA-00000002Vvt-0tZJ
	for linux-um@lists.infradead.org;
	Sun, 29 Nov 2026 21:34:12 +0000
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.stl.internal (Postfix) with ESMTP id 9E5661D00543
	for <linux-um@lists.infradead.org>; Sun, 29 Nov 2026 16:34:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Sun, 29 Nov 2026 16:34:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1795988046;
	 x=1796074446; bh=hTDiL9KE2Pty9xgTcsPE2QaWbmlc5RCehz3wp54fN4w=; b=
	KG672141si0aiLWEF2RsUJbFTIyRHqfRaGlPBJoZ0qDxvHZyWu86dMiXW8DtI+Cn
	LOwlIi0p7RfKr6FHHAh7VG2+qmHKXC+MFnSGAyfpehb5oSpCPUl1fpO4v0RH2/9P
	BMflUHb+gvBq7zmTAYjWwS29kcRZim6FHJJRpGhTqEOY3r7aWoc8ieFH/FPhjUBw
	5xUBA0JoxuuwbI6ravgZJbISqw8O3oKDy2jzM665P1qnECVW56KNK7Sd8V/ns0JK
	4ed9V7RmE8yQcATBmKB44nx1fJhrrENLYw6pgoBbYCU/TCdbqLUCDmNnuHtsJ9Y/
	PxCUt5vMMbw//VAkpTxLtg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1795988046; x=1796074446; bh=h
	TDiL9KE2Pty9xgTcsPE2QaWbmlc5RCehz3wp54fN4w=; b=knIatpUSdCOcP1hEP
	zSA6kkXLT+USnTJfulQqBE3H0IwJnuHkoW7ccYwfMxcyY9F3fh5+NqVoSjW84v6v
	SDhrmKgLoq0KvVtJgKY08+WVcTqQFwzuYtu3fQR1oIBroA6a/wQLHG7AoBHNHGX4
	LKxpUivjnxFC3mkF5oHrP95VnKiYzRwJBjhublKxV9TKpu7l7p7DbTHIGdAkPcF3
	NrZCFLqzL8MmClE23ybsGUNjV+T9yV73wMX0bsnpy6N3qEHaZg0XfceZvvnA505I
	2d10VaiKlkp6EA4QBrX6MoNLENB9wXTfusvs7oeTXFZfLMSOBSsBaa2iQybeufzQ
	4yUIQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795988046; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LXVtQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm3:rsa-sha256:cJb+vN3kk8KsUQbuAEs6yl1f0UBpcA4I5ujpw/7F7vYcgwL
	8JvrzUbAgmHQSyeEGX1PhITBmzmavgGTIoO8e6x16yCXccIvNfbQPg6BNQ863L7+
	HMqmD5rmwicfC4yCXCf7rStgTRNIhNY2PpnlYyMosvawhui+/l79ot28peFvLsH0
	vfriQ3IZhbP+/mbpNSWodp8D8kV0pdnOIcn3/BqgGw+WnxSHKHaD5+CRkq3DiCyg
	Faxulpk6t2AveCSUNQHm6DIpaPrbe7YdHCQoTxqlzv4FJ+8IzfAn+R0UvDI+3+gj
	quR1dSpk1dN5eSMHvmNODgRnBkIvtKvJR9b4ChA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:ctE+Hb6dvOIvQ8rv22Ech5S/nUzieRyCwn3SsgdzqFo=:U+0ALr++iVF7i4yumdEtfAShHfCBQspxNYa+qw3X/OU=;
X-ME-Sender: <xms:TZoMa0TL3PHRhECgE3Nci8svFzD_hmIFutx87XiyjBBNmLAKrfL7fg>
    <xme:TZoMa4sBNcmMILRNrg8iGdKKiM_El3ho3Sw-DfA6UpQGDmCi7JvVVeMK_X9F-buUz
    tjxbA5JxS7NRETc2CNAXMYEdw2aOGSWDR0EYG9-BvNaalJv5gNA>
X-ME-Received: <xmr:TZoMa27cB_O6sSIww-qa1m91_rQNB0nTSJjc84djzT2IA92bH9g3vXYA14Jh9-XmfhXbdJEMwt2zKqZQnbSdaCpK6PFbOVI>
X-ME-Proxy-Cause: dmFkZTGfp+6UBLGiiDzhhvWZmQgOIh1cOq5mJlXMIt9t8f7mgPkw9O54UqDYx8m+G8xM/o
    Glp6CyspmZznXyFFGTCiv0+krGDh55+K3LA9NTcd2lLQv7PKNzaQhv27TLlWxE8jja9yt/
    eWlUFkLA5Mr6taIlfz0dk/M2LK2EBEcXYVypLDPkiTTWLeGvj4LSG0FLNy+RdJxiQyRXZn
    Wtdviy/lwLA5MUDNqsONoZ0BA3L1qr3jXexL1MpEbyY/vX4FIEohn710ZVd5tExKi7b4rL
    GDdjuLOQekOyngfsMy6xhvW4PC8qoH2NEz/5pIsvLOSQuF+h6FUmbTSUtapjYLQKLuF1HO
    K2B5RoeZCzNMB4Q65oZ9vBthPCwEhGRm4a1y330YYrERoyNxWxICd8/6i0AYAQ/Y/L33Cv
    jhEOKeVT9mAI57h5w94rp4Zya5sNtCRdJl4PNxdEyF0gncB0lTTDYEaeI2u3ZzVZHPVH61
    Bt5zJckv6p/B1kKi4GKQUL6R/FFpi99KfLtXaA7gMNqJOY1QlBd0u1A7Xd4qpCV7dT7AdI
    BethoJukmlN634KWQ8KcgBvihX47G7DB0tn8ZiJbhNRzbqRn8B0YRJeDetrEVoFoe2eNiq
    zhd6CXNsqnzUYf+M4xG12040I7GEb7pvgFBSso0suvX/hKV0idzwh52ejXNw
X-ME-Proxy: <xmx:TZoMa_LmgUi9bK7oH3Q3fwnOe_roV0qqTikL4rfxFyaBjYTakZ9jHQ>
    <xmx:TZoMa4S1Q3LihjpPdImpjV7_N7cxgz20Y73btSBzp2ZPaqNh-Cmn9A>
    <xmx:TZoMa6q4asZ91N4pZ4z4gG6mATdWJyZyMe75tOK_2N8ptG5zmtxr-g>
    <xmx:TZoMa-akXTk0fQiNvzHx2LmQTv8jwHCNt_qZXuugYmH7dJo3yaHVtA>
    <xmx:TpoMa8wovKHuGOaykYwYujZJiVHRG1S838zSvOq25r5MTsarGzZJYDYz>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 16:34:00 -0500 (EST)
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
Subject: [PATCH v4 5/8] afs: use d_alloc_trylock in afs_sillyrename()
Date: Mon, 30 Nov 2026 08:21:41 +1100
Message-ID: <20261129213259.2837044-6-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261129213259.2837044-1-neilb@ownmail.net>
References: <20261129213259.2837044-1-neilb@ownmail.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_133410_565688_AD0E43B1 
X-CRM114-Status: GOOD (  19.64  )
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

Rather than performing a normal lookup (which will be awkward with future
locking changes) use d_alloc_trylock() to find a dentry for an
unused name, and use an open-coded lookup_slow() to see if it is free on
the server.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/afs/dir.c       |  6 ++---
 fs/afs/dir_silly.c | 56 ++++++++++++++++++++++++++++++++--------------
 fs/afs/internal.h  |  2 ++
 3 files changed, 43 insertions(+), 21 deletions(-)

diff --git a/fs/afs/dir.c b/fs/afs/dir.c
index a98cf2059394..aa0d83f7ecf1 100644
--- a/fs/afs/dir.c
+++ b/fs/afs/dir.c
@@ -19,8 +19,6 @@
 #include "afs_fs.h"
 #include "xdr_fs.h"
 
-static struct dentry *afs_lookup(struct inode *dir, struct dentry *dentry,
-				 unsigned int flags);
 static int afs_dir_open(struct inode *inode, struct file *file);
 static int afs_readdir(struct file *file, struct dir_context *ctx);
 static int afs_d_revalidate(struct inode *dir, const struct qstr *name,
@@ -969,8 +967,8 @@ static struct dentry *afs_lookup_atsys(struct inode *dir, struct dentry *dentry)
 /*
  * look up an entry in a directory
  */
-static struct dentry *afs_lookup(struct inode *dir, struct dentry *dentry,
-				 unsigned int flags)
+struct dentry *afs_lookup(struct inode *dir, struct dentry *dentry,
+			  unsigned int flags)
 {
 	struct afs_vnode *dvnode = AFS_FS_I(dir);
 	struct afs_fid fid = {};
diff --git a/fs/afs/dir_silly.c b/fs/afs/dir_silly.c
index 982bb6ec15f0..e07c882c4fc7 100644
--- a/fs/afs/dir_silly.c
+++ b/fs/afs/dir_silly.c
@@ -112,7 +112,8 @@ int afs_sillyrename(struct afs_vnode *dvnode, struct afs_vnode *vnode,
 		    struct dentry *dentry, struct key *key)
 {
 	static unsigned int sillycounter;
-	struct dentry *sdentry = NULL;
+	struct dentry *sdentry = NULL, *old;
+	struct inode *dir = dentry->d_parent->d_inode;
 	unsigned char silly[16];
 	int ret = -EBUSY;
 
@@ -122,23 +123,44 @@ int afs_sillyrename(struct afs_vnode *dvnode, struct afs_vnode *vnode,
 	if (dentry->d_flags & DCACHE_NFSFS_RENAMED)
 		return -EBUSY;
 
-	sdentry = NULL;
-	do {
-		dput(sdentry);
-		sillycounter++;
-
-		/* Create a silly name.  Note that the ".__afs" prefix is
-		 * understood by the salvager and must not be changed.
-		 */
-		scnprintf(silly, sizeof(silly), ".__afs%04X", sillycounter);
-		sdentry = lookup_noperm(&QSTR(silly), dentry->d_parent);
+newname:
+	sillycounter++;
 
-		/* N.B. Better to return EBUSY here ... it could be dangerous
-		 * to delete the file while it's in use.
-		 */
-		if (IS_ERR(sdentry))
-			goto out;
-	} while (!d_is_negative(sdentry));
+	/*
+	 * Create a silly name.  Note that the ".__afs" prefix is
+	 * understood by the salvager and must not be changed.
+	 */
+	scnprintf(silly, sizeof(silly), ".__afs%04X", sillycounter);
+	sdentry = d_alloc_trylock(dentry->d_parent, &QSTR(silly));
+	if (sdentry == ERR_PTR(-EWOULDBLOCK))
+		/* try another name */
+		goto newname;
+	/* N.B. Better to return EBUSY here ... it could be dangerous
+	 * to delete the file while it's in use.
+	 */
+	if (IS_ERR(sdentry))
+		goto out;
+	if (!d_in_lookup(sdentry)) {
+		if (d_really_is_negative(sdentry)) {
+			/* try to get an in-lookup dentry */
+			d_drop(sdentry);
+			sillycounter--;
+		}
+		dput(sdentry);
+		goto newname;
+	}
+	/* This name isn't known locally - check on server */
+	old = afs_lookup(dir, sdentry, 0);
+	d_lookup_done(sdentry);
+	if (IS_ERR(old)) {
+		dput(sdentry);
+		goto out;
+	}
+	if (old || d_is_positive(sdentry)) {
+		dput(old);
+		dput(sdentry);
+		goto newname;
+	}
 
 	ihold(&vnode->netfs.inode);
 
diff --git a/fs/afs/internal.h b/fs/afs/internal.h
index 6690df4f092a..7b666ab9a026 100644
--- a/fs/afs/internal.h
+++ b/fs/afs/internal.h
@@ -1111,6 +1111,8 @@ ssize_t afs_read_dir(struct afs_vnode *dvnode, struct file *file)
 	__acquires(&dvnode->validate_lock);
 extern void afs_d_release(struct dentry *);
 extern void afs_check_for_remote_deletion(struct afs_operation *);
+extern struct dentry *afs_lookup(struct inode *dir, struct dentry *dentry,
+				 unsigned int flags);
 
 /*
  * dir_edit.c
-- 
2.50.0.107.gf914562f5916.dirty


