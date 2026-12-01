Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0984606A329
	for <linux-um@archiver.kernel.org>; Fri, 11 Dec 2026 18:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y/+c76OF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=massivetech.ru header.i=@massivetech.ru header.a=rsa-sha256 header.s=dkim header.b=omG0wX9R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Date:From:
	References:In-Reply-To:Message-ID:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SoNyI3f9mxcwXcy3oSTdzkRs/PCtzNAZajMIx+ewRmQ=; b=y/+c76OFvYC2qQMZqo922pA8i6
	IN/bo2r2m3Z5Q3A9ju7jXdp8rqafLVyyWOO2qqg4egJ8phNLNTJmDY6hf+o4BAGgP8UvVLUeG+1tv
	gEYZ8+3WqCNCvC5T3152Rla58IfJmZcphZW2aeM9LZZqmFo+Gw0q3b7XXy8GeZeIj01GUo6mnRRKc
	KStjZ1uidlch5hak6+vzLqu/3jHEFtd0/Xqzc/6b2jdKo3LY1ejHCKpWTxTK8lbEXC/QvQBDx1j2h
	m1BJxryS36v29F6k9oqbIpr2BOKwj8w5EdTVUkcNXVckPqIt4jIcF7EKY0m/8bZ/NSJM9MIMXU4GI
	MaeSpY2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5hS-00000001j2e-2yN4;
	Fri, 11 Dec 2026 18:50:34 +0000
Received: from mail.shopvds.ru ([89.108.82.222])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYO1Y-00000008H9h-3DUM;
	Tue, 01 Dec 2026 13:36:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=massivetech.ru; s=dkim; h=Cc:To:Subject:Date:From:References:In-Reply-To:
	Message-ID:Sender:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=SoNyI3f9mxcwXcy3oSTdzkRs/PCtzNAZajMIx+ewRmQ=; b=omG0wX9RG/HU22+JsKLzWFtybJ
	+FihDn/go8cOI2MmTS5eSfEBU6h/sCM4vE9PaeU3s2zi4FLL/X/vfHIx4/KSVoiFbNyZNwo0drHsC
	E1PDi3p3a2HQ9bsS3QeESY9fFFBy6VRa8QepDRHElBiQfupaoB9LzhxLzaAye0oExnvlYy1hGYUxt
	xIm0DolseF7rhB1sBWLqaxhIIA76i9R9fONbjToN4gjBbTPJhTsrh6wiu3GIDxlTzCN2V/1kMMMya
	FygvfvLqDcJyiwP3atwDTNLL5FySXKnGIw+1/wPBsqvsbTuNJSOvMwh3cXVDroXyXRJqwRLFMhL0U
	KqiO7sAg==;
Received: from root by panel.shopvds.ru with local (Exim 4.97)
	(envelope-from <info@massivetech.ru>)
	id 1xYO0Q-0000000FxHk-1AH5;
	Tue, 01 Dec 2026 16:34:50 +0300
Message-ID: <1247f80c5e87c61d8a9ee865358106c82f63c498.1796132090.git.info@massivetech.ru>
In-Reply-To: <cover.1796132090.git.info@massivetech.ru>
References: <cover.1796132090.git.info@massivetech.ru>
From: Konstantin Adzer <info@massivetech.ru>
Date: Tue, 1 Dec 2026 16:06:09 +0300
Subject: [PATCH 1/3] fuse: return ERR_PTR() from fuse_iget()
To: Alexander Viro <viro@zeniv.linux.org.uk>,
    Christian Brauner <brauner@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Dan Williams <djbw@kernel.org>,
    Vishal Verma <vishal.l.verma@intel.com>,
    Dave Jiang <dave.jiang@intel.com>,
    Alison Schofield <alison.schofield@intel.com>,
    Eric Van Hensbergen <ericvh@kernel.org>,
    Latchesar Ionkov <lucho@ionkov.net>,
    Dominique Martinet <asmadeus@codewreck.org>,
    Christian Schoenebeck <linux_oss@crudebyte.com>,
    David Sterba <dsterba@suse.com>,
    David Howells <dhowells@redhat.com>,
    Marc Dionne <marc.dionne@auristor.com>,
    Luis de Bethencourt <luisbg@kernel.org>,
    Salah Triki <salah.triki@gmail.com>,
    Chris Mason <mason@kernel.org>,
    Ilya Dryomov <idryomov@gmail.com>,
    Alex Markuze <amarkuze@redhat.com>,
    Xiubo Li <xiubo.li@clyso.com>,
    Viacheslav Dubeyko <slava@dubeyko.com>,
    Jan Harkes <jaharkes@cs.cmu.edu>,
    coda@cs.cmu.edu,
    Nicolas Pitre <nico@fluxnic.net>,
    Tyler Hicks <code@tyhicks.com>,
    Gao Xiang <xiang@kernel.org>,
    Chao Yu <chao@kernel.org>,
    Yue Hu <zbestahu@gmail.com>,
    Jingbo Xu <jefflexu@163.com>,
    Sandeep Dhavale <dhavale@google.com>,
    Hongbo Li <hongbohbli@tencent.com>,
    Chunhai Guo <guochunhai@vivo.com>,
    Jan Kara <jack@suse.cz>,
    "Theodore Ts'o" <tytso@mit.edu>,
    Andreas Dilger <adilger.kernel@dilger.ca>,
    Baokun Li <libaokun@linux.alibaba.com>,
    Ojaswin Mujoo <ojaswin@linux.ibm.com>,
    "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
    Zhang Yi <yi.zhang@huawei.com>,
    Jaegeuk Kim <jaegeuk@kernel.org>,
    Miklos Szeredi <miklos@szeredi.hu>,
    Andreas Gruenbacher <agruenba@redhat.com>,
    John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
    Yangtao Li <frank.li@vivo.com>,
    Richard Weinberger <richard@nod.at>,
    Anton Ivanov <anton.ivanov@cambridgegreys.com>,
    Johannes Berg <johannes@sipsolutions.net>,
    Mikulas Patocka <mikulas@artax.karlin.mff.cuni.cz>,
    David Woodhouse <dwmw2@infradead.org>,
    Dave Kleikamp <shaggy@kernel.org>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Tejun Heo <tj@kernel.org>,
    Trond Myklebust <trondmy@kernel.org>,
    Anna Schumaker <anna@kernel.org>,
    Ryusuke Konishi <konishi.ryusuke@gmail.com>,
    Namjae Jeon <linkinjeon@kernel.org>,
    Hyunchul Lee <hyc.lee@gmail.com>,
    Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
    Mark Fasheh <mark@fasheh.com>,
    Joel Becker <jlbec@evilplan.org>,
    Joseph Qi <joseph.qi@linux.alibaba.com>,
    Heming Zhao <heming.zhao@suse.com>,
    Mike Marshall <hubcap@omnibond.com>,
    Martin Brandenburg <martin@omnibond.com>,
    Amir Goldstein <amir73il@gmail.com>,
    Anders Larsen <al@alarsen.net>,
    Paulo Alcantara <pc@manguebit.org>,
    Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>,
    Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>,
    Phillip Lougher <phillip@squashfs.org.uk>,
    Zhihao Cheng <chengzhihao1@huawei.com>,
    Jori Koolstra <jkoolstra@xs4all.nl>,
    Damien Le Moal <dlemoal@kernel.org>,
    Naohiro Aota <naohiro.aota@wdc.com>,
    Johannes Thumshirn <jth@kernel.org>,
    Johannes Weiner <hannes@cmpxchg.org>,
    "Michal Koutný" <mkoutny@suse.com>,
    linux-doc@vger.kernel.org,
    nvdimm@lists.linux.dev,
    linux-cxl@vger.kernel.org,
    v9fs@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-afs@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    linux-btrfs@vger.kernel.org,
    ceph-devel@vger.kernel.org,
    codalist@coda.cs.cmu.edu,
    ecryptfs@vger.kernel.org,
    linux-erofs@lists.ozlabs.org,
    linux-ext4@vger.kernel.org,
    linux-f2fs-devel@lists.sourceforge.net,
    fuse-devel@lists.linux.dev,
    gfs2@lists.linux.dev,
    linux-um@lists.infradead.org,
    linux-mtd@lists.infradead.org,
    jfs-discussion@lists.sourceforge.net,
    driver-core@lists.linux.dev,
    linux-nfs@vger.kernel.org,
    linux-nilfs@vger.kernel.org,
    ntfs@lists.linux.dev,
    ntfs3@lists.linux.dev,
    ocfs2-devel@lists.linux.dev,
    devel@lists.orangefs.org,
    linux-unionfs@vger.kernel.org,
    linux-cifs@vger.kernel.org,
    samba-technical@lists.samba.org,
    cgroups@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_053601_772768_5921AE84 
X-CRM114-Status: GOOD (  14.09  )
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Fri, 11 Dec 2026 10:50:32 -0800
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

fuse_iget() returns NULL on any failure, and its callers turn that into
-ENOMEM. Return ERR_PTR(-ENOMEM) instead and pass the error on in the
callers, so that fuse_iget() can forward the error of iget5_locked()
once that returns ERR_PTR().

No functional change.

Signed-off-by: Konstantin Adzer <info@massivetech.ru>
---
 fs/fuse/dir.c     | 13 +++++++------
 fs/fuse/inode.c   | 14 +++++++++-----
 fs/fuse/readdir.c |  4 ++--
 3 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
index a04d93d5fc44..e6bf99b76993 100644
--- a/fs/fuse/dir.c
+++ b/fs/fuse/dir.c
@@ -599,8 +599,9 @@ int fuse_lookup_name(struct super_block *sb, u64 nodeid, const struct qstr *name
 	*inode = fuse_iget(sb, outarg->nodeid, outarg->generation,
 			   &outarg->attr, ATTR_TIMEOUT(outarg),
 			   attr_version, evict_ctr);
-	err = -ENOMEM;
-	if (!*inode) {
+	if (IS_ERR(*inode)) {
+		err = PTR_ERR(*inode);
+		*inode = NULL;
 		fuse_chan_queue_forget(fm->fc->chan, forget, outarg->nodeid, 1);
 		goto out;
 	}
@@ -903,11 +904,11 @@ static int fuse_create_open(const struct mnt_idmap *idmap, struct inode *dir,
 	ff->open_flags = outopenp->open_flags;
 	inode = fuse_iget(dir->i_sb, outentry.nodeid, outentry.generation,
 			  &outentry.attr, ATTR_TIMEOUT(&outentry), 0, 0);
-	if (!inode) {
+	if (IS_ERR(inode)) {
 		flags &= ~(O_CREAT | O_EXCL | O_TRUNC);
 		fuse_sync_release(NULL, ff, flags);
 		fuse_chan_queue_forget(fm->fc->chan, forget, outentry.nodeid, 1);
-		err = -ENOMEM;
+		err = PTR_ERR(inode);
 		goto out_err;
 	}
 	kfree(forget);
@@ -1030,9 +1031,9 @@ static struct dentry *create_new_entry(const struct mnt_idmap *idmap, struct fus
 
 	inode = fuse_iget(dir->i_sb, outarg.nodeid, outarg.generation,
 			  &outarg.attr, ATTR_TIMEOUT(&outarg), 0, 0);
-	if (!inode) {
+	if (IS_ERR(inode)) {
 		fuse_chan_queue_forget(fm->fc->chan, forget, outarg.nodeid, 1);
-		return ERR_PTR(-ENOMEM);
+		return ERR_CAST(inode);
 	}
 	fuse_dentry_set_epoch(entry, epoch);
 	kfree(forget);
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 399e5b28c111..23a4bbf5dfa0 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -498,7 +498,7 @@ struct inode *fuse_iget(struct super_block *sb, u64 nodeid,
 
 		inode = new_inode(sb);
 		if (!inode)
-			return NULL;
+			return ERR_PTR(-ENOMEM);
 
 		fuse_init_inode(inode, attr, fc);
 		fi = get_fuse_inode(inode);
@@ -506,7 +506,7 @@ struct inode *fuse_iget(struct super_block *sb, u64 nodeid,
 		fi->submount_lookup = fuse_alloc_submount_lookup();
 		if (!fi->submount_lookup) {
 			iput(inode);
-			return NULL;
+			return ERR_PTR(-ENOMEM);
 		}
 		/* Sets nlookup = 1 on fi->submount_lookup->nlookup */
 		fuse_init_submount_lookup(fi->submount_lookup, nodeid);
@@ -517,7 +517,7 @@ struct inode *fuse_iget(struct super_block *sb, u64 nodeid,
 retry:
 	inode = iget5_locked(sb, nodeid, fuse_inode_eq, fuse_inode_set, &nodeid);
 	if (!inode)
-		return NULL;
+		return ERR_PTR(-ENOMEM);
 
 	is_new_inode = inode_state_read_once(inode) & I_NEW;
 	if (is_new_inode) {
@@ -1716,8 +1716,8 @@ static int fuse_fill_super_submount(struct super_block *sb,
 	fuse_fill_attr_from_inode(&root_attr, parent_fi);
 	root = fuse_iget(sb, parent_fi->nodeid, 0, &root_attr, 0, 0,
 			 fuse_get_evict_ctr(fm->fc));
-	if (!root)
-		return -ENOMEM;
+	if (IS_ERR(root))
+		return PTR_ERR(root);
 	/*
 	 * This inode is just a duplicate, so it is not looked up and
 	 * its nlookup should not be incremented.  fuse_iget() does
@@ -1858,6 +1858,10 @@ int fuse_fill_super_common(struct super_block *sb, struct fuse_fs_context *ctx)
 
 	err = -ENOMEM;
 	root = fuse_get_root_inode(sb, ctx->rootmode);
+	if (IS_ERR(root)) {
+		err = PTR_ERR(root);
+		goto err_free_vdax;
+	}
 	set_default_d_op(sb, &fuse_dentry_operations);
 	root_dentry = d_make_root(root);
 	if (!root_dentry)
diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index c1e2a8fd834e..880b489ec42c 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -239,10 +239,10 @@ static int fuse_direntplus_link(struct file *file,
 		inode = fuse_iget(dir->i_sb, o->nodeid, o->generation,
 				  &o->attr, ATTR_TIMEOUT(o),
 				  attr_version, evict_ctr);
-		if (!inode) {
+		if (IS_ERR(inode)) {
 			d_lookup_done(dentry);
 			dput(dentry);
-			return -ENOMEM;
+			return PTR_ERR(inode);
 		}
 
 		fuse_dentry_set_epoch(dentry, epoch);
-- 
2.56.1


