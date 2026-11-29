Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAACB606A31C
	for <linux-um@archiver.kernel.org>; Sun, 29 Nov 2026 21:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pc7U7/4O;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=mWZ1H27r;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=gsKo+ow7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Content-Type:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=n/4VZ7nVHNMeVsBo8A1rFyijwIjJDPxIuKDhcmNmX1g=; b=Pc7U7/4OiQvpDoyFIF+FJW0lwf
	AqdroWH3+24aRTmmTdABlK4WmEw5k+osvHRuZttIuQ8R3WBuvH6Y9oduG3Wn7TNXPtytqCHpa0Kq/
	zvbm5hHBUMPenQWGltwsf3Yt0QTacQLOaYhxsTU4zKrAyNzO9gjQg77ek/rl48x6hGzoboyZk25N0
	887BF/7JZF+s2SmRV2/q6Vhv0llooOZznI9k2vXzxpUVlUZBdhR1Fx7LDjHRg8zYxZulZsfoNcggh
	65qZp7ew/lDZmHXcwn3Ob2v4rSAC7QRE+tmfmC3DP86C7EVPAC3EzvecqbgnqdzpEnIlPUu+Sz5m3
	APplO4zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmXn-00000002W7W-2rNC;
	Sun, 29 Nov 2026 21:34:47 +0000
Received: from fout-b3-smtp.messagingengine.com ([202.12.124.146])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmXc-00000002W4G-1c6i
	for linux-um@lists.infradead.org;
	Sun, 29 Nov 2026 21:34:46 +0000
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id CD1D21D0055A
	for <linux-um@lists.infradead.org>; Sun, 29 Nov 2026 16:34:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Sun, 29 Nov 2026 16:34:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1795988074;
	 x=1796074474; bh=n/4VZ7nVHNMeVsBo8A1rFyijwIjJDPxIuKDhcmNmX1g=; b=
	mWZ1H27r3aPlgFYNuZyStwOi/GMEnoIlJRRD9UYDltxgF6NopkhPHocaPHYzifLw
	WjF45T150ba01ND0Iq7ruZ+GBeodj8D0ON6IGWnYWkZzgTO+VTyz25bp90dllrKp
	S02hNRps3NBuNRJ7TlAh96P4T9tflXhiAkUAoQKntHZEBXqc2IXdyQVFf5DNQW17
	PTknMh2R8lUcAbCaWjaBmI8e3DEFsvW99hwLD4ttFlxmDVhQU+LP0/G6UuzADbay
	+Pkzqww8zP5che1uN9o5aJPNIFwH7zeVy53o3ztUu9DKPTnECFQb1nmYbVoTZimm
	UXvRw12/c8STMzIHPcNDsQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1795988074; x=1796074474; bh=n
	/4VZ7nVHNMeVsBo8A1rFyijwIjJDPxIuKDhcmNmX1g=; b=gsKo+ow7zpS619jAf
	ThX/2cZZIS5hbnrGhfH0BhfQAPDoo/5qtbAMvdZOPyBJftHCYXZfMcOYC/tbA9DX
	9vLNP8tzBPNDLbysjjxkCVT3mFuoLkAP8o/1vthWAKoLWDyEcttySvNr2qefXwxk
	wxOmjrFdSNF0Q8Bt6q12za39uTCX6a+nlHmpA3Eg5H1wONLyzAtVbZFhWH/AKGlO
	h6ZJrqGVKHygtoCF7lIjLH0yG47zX9EIXg7sXAstIJ+PsIEwUOt3fUg4ULA8NGUm
	s/mmA+BQWfYXLYuzjZD85OYgB8DdmEsb3Mc597zkLbU+x6Tl+749kT45/eTVZttp
	2eocA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795988074; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LXVtQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm3:rsa-sha256:gLZX9pvdp6/1ar9WlZL915gWZOyLRovgTVadF1rRFZVZ+ng
	ahV84PeD2rH86GlRG1xNde+kwXX/ebbxA5ss+KVR12QMTKyRMR7+sVxgKOicizRx
	xtdoBboUAvzE41ZMYrA7WNCC65dmyGjoxL4l7oPN9KcGRRkzTye/Jun+JGvoTFq5
	2ewOlh/oY+iwW8vvOmXevZUxRqZnKjMbab7zSlBSIKPtUQ9IQRDOIHbwNLh5H76P
	QoNLEGidFTp2i/o0ap4xe5yG11Q+tmofGVeVspTwfujLcbvOXfN9r1NKl9Xwfksg
	ceGdr3chyaU4UMSTwITtUvOrWPVzk0dJHfjuGOg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:A9JoGhcYCGHBWFVa9I+WGDm4jHSSYu/XaavBZyAqHDw=:k+jQreKxUpf6fI/BL7k7NHY8HCtILR3ke4W3tmaNIuU=;
X-ME-Sender: <xms:apoMawpS06lDek9I4y5jgZRGCjbp8eOOD2s7q6yekkfdL19nMledXw>
    <xme:apoMa9lHyozvLFfopPanvMYQNo5nscsiGrh58WuBrEzLCPcc3TTOycvsItwEh6FY8
    IU7dCftBV_wJ1daMQxX7iqIomuHWfbV2_3KAqmgasvmQ6AJiwA>
X-ME-Received: <xmr:apoMa6TfqMq_X4FyP4DbKRBxuINMTiV8s0FhsIkKDnvZR4rqVbwPjLjNq5UvIramqVdmo6_FYzxzWBq19_-nbs1lM35S69U>
X-ME-Proxy-Cause: dmFkZTERuyqcLHBk8qrtJT0jNR2fvUsESQgJk9unHqY9jX9wE6FhL9iKDpYWVXOnP0mNCJ
    aVdYvG9YJa00KYx9biW/42BP6eXd6+ZTADzba4HSAvfKf6I5zI0YpzaxZ0Cp8TL3hTpIuP
    EtqvHWsdbKZnVNhdYZEbf+n96Q1VX9ODmGVpJyFotFMSR8iA6Meypg6ililxhrU5L37Enu
    YSYbVy9qd6HOKA5Icr/GC2TtrMKUsZ90Drnst1FhwNtEEe2sKXQdybIGMXZyRR2uVU619B
    gThw2TdBRih6yY8r+k24Pct3pGA/6+DkIG1e8oRFU+LkTcTUIbKJlknRS/Oiw2Zyc7uINE
    7uqPk34FM0tZ3gs2dEt64CjWIw4GLhieCDX92E0RCTZcIBF4EhxIpOVjHI+vM6/N8IbufZ
    oDlV1FY/oC43ZlBTSxTUp/BbibhbbAdY5RIiZUmGu6qBu/fIOCIoBg/9KyaLwswhY0CTvo
    estiNPkeTy5TgzEW52jPIYlxLHOg+PALMDHUW0czfHEzCXOtS7xFo5Ctn4I2Cv1Pszp0UI
    /NK5mMfA6hAW4zlsbhS0Wx7UzzVm1lgkZexocXcY4A918mHfLh90CrN4eEcelktuGvkYaY
    TT5x+EWCVnVWOgwQsG86Lh4gmEHgVfAmU3PVRzze5l1WADTXQjGkk6vSsblA
X-ME-Proxy: <xmx:apoMa_DIuoqODFRBhw9tc9F3AQTPbhhv0JHzvqsO1OZ5KaV-YNowGw>
    <xmx:apoMa6oirlnRTkbW5oUh3oY8bnDZd1CQzs83YTkTJLKsbfP4Xmm-2g>
    <xmx:apoMa9hV039lDvSteEJ9LKegKIuieNgMDDVqJ5ig-xxDBBpz_EiY8g>
    <xmx:apoMa3zlh_KXYJBR21OQa33L6WAsadvhrtT_6aLnBhf4vv7ccWj5Ww>
    <xmx:apoMazF9DO5p3lN8RYpajFiDjvquS0nwQ1ZoPDf-SwpoiIxd27a1xu7s>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 16:34:28 -0500 (EST)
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
Subject: [PATCH v4 8/8] afs: lookup_atsys to drop and reclaim lock.
Date: Mon, 30 Nov 2026 08:21:44 +1100
Message-ID: <20261129213259.2837044-9-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261129213259.2837044-1-neilb@ownmail.net>
References: <20261129213259.2837044-1-neilb@ownmail.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_133436_468979_292FFF4C 
X-CRM114-Status: GOOD (  18.39  )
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

If afs is asked to lookup a name ending with @sys, it needs to look up
a different name for which it might need to allocate a dentry with
d_alloc_parallel().
This is done while the parent lock is held which will be a problem in
a future patch where the ordering of the parent lock and
d_alloc_parallel() locking is reversed.

There is no actual need to hold the lock during this nested lookup.  The
original dentry will never be used - it is left unhashed and a dentry
with the alternate name is returned.

With this patch we unlock the directory and unlock (d_lookup_done) the
dnetry early and reclaim the directory lock later.  Then we use
lookup_noperm_unlocked() for the nested lookup.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/afs/dir.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/fs/afs/dir.c b/fs/afs/dir.c
index b40e02143224..b4f2bcdc35b3 100644
--- a/fs/afs/dir.c
+++ b/fs/afs/dir.c
@@ -913,7 +913,8 @@ static struct inode *afs_do_lookup(struct inode *dir, struct dentry *dentry)
 /*
  * Look up an entry in a directory with @sys substitution.
  */
-static struct dentry *afs_lookup_atsys(struct inode *dir, struct dentry *dentry)
+static struct dentry *afs_lookup_atsys(struct inode *dir, struct dentry *dentry,
+				       unsigned int flags)
 {
 	struct afs_sysnames *subs;
 	struct afs_net *net = afs_i2net(dir);
@@ -938,6 +939,18 @@ static struct dentry *afs_lookup_atsys(struct inode *dir, struct dentry *dentry)
 	refcount_inc(&subs->usage);
 	read_unlock(&net->sysnames_lock);
 
+	/*
+	 * We need the directory to be unlocked so we can perform other lookups.
+	 * We don't need the lock any more, we just need the name which we
+	 * have taken a copy of.
+	 * We won't be instantiating this dentry, so end lookup now.  This
+	 * makes it safe to take the parent lock in lookup_noperm_unlocked().
+	 */
+	d_lookup_done(dentry);
+	if (flags & LOOKUP_SHARED)
+		inode_unlock_shared(dir);
+	else
+		inode_unlock(dir);
 	for (i = 0; i < subs->nr; i++) {
 		name = subs->subs[i];
 		len = dentry->d_name.len - 4 + strlen(name);
@@ -947,7 +960,7 @@ static struct dentry *afs_lookup_atsys(struct inode *dir, struct dentry *dentry)
 		}
 
 		strcpy(p, name);
-		ret = lookup_noperm(&QSTR(buf), dentry->d_parent);
+		ret = lookup_noperm_unlocked(&QSTR(buf), dentry->d_parent);
 		if (IS_ERR(ret) || d_is_positive(ret))
 			goto out_s;
 		dput(ret);
@@ -958,6 +971,10 @@ static struct dentry *afs_lookup_atsys(struct inode *dir, struct dentry *dentry)
 	 */
 	ret = NULL;
 out_s:
+	if (flags & LOOKUP_SHARED)
+		inode_lock_shared(dir);
+	else
+		inode_lock_nested(dir, I_MUTEX_PARENT);
 	afs_put_sysnames(subs);
 	kfree(buf);
 out_p:
@@ -1003,7 +1020,7 @@ struct dentry *afs_lookup(struct inode *dir, struct dentry *dentry,
 	    dentry->d_name.name[dentry->d_name.len - 3] == 's' &&
 	    dentry->d_name.name[dentry->d_name.len - 2] == 'y' &&
 	    dentry->d_name.name[dentry->d_name.len - 1] == 's')
-		return afs_lookup_atsys(dir, dentry);
+		return afs_lookup_atsys(dir, dentry, flags);
 
 	afs_stat_v(dvnode, n_lookup);
 	inode = afs_do_lookup(dir, dentry);
-- 
2.50.0.107.gf914562f5916.dirty


