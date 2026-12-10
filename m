Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0823606A325
	for <linux-um@archiver.kernel.org>; Fri, 11 Dec 2026 18:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sSyU1jln;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hh0jCjY8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E91g7L+rsmqsM3abvkVzSoqMdc/G3guG6D8TJukretE=; b=sSyU1jln2JO/ZS3UV3/VvJh3wc
	IEbscVZNa75z7TQ8XsteXQAQNr8kYwluaahgfC9/GqmDbz5crXsV6WqJMnqcxR2TflUfYVfcHb9NQ
	pI+LlFothQh+p0gKpJkHBP07os9wpIXcHGtuJYZb2YIGJOXOkZejvMkSK27j7lhfBZ8P5TDLu1Bhp
	uNkiJH/DZZ7SGuKAnI4RVRvzcn9CMAo4Q2MTNDdFtFaBNcSqa9y0uvTkfB8exVa9EeguKP1lg47lm
	0kbmRHOOXsyjHOSHLh4KKZbWMfQYF6rxIf5s8QSmwloy3NPxP5YyCqEMsmPUhlg5MCw4uaOvKTVJI
	io/VqTOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5hS-00000001j34-42GR;
	Fri, 11 Dec 2026 18:50:34 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZtV-0000000EEyM-1AzU;
	Thu, 10 Dec 2026 08:52:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EEE866233A;
	Thu, 10 Dec 2026 08:52:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19F8D1F00A06;
	Thu, 10 Dec 2026 08:52:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892771;
	bh=E91g7L+rsmqsM3abvkVzSoqMdc/G3guG6D8TJukretE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hh0jCjY8dNPk7AfofON2VGj3qc+PlDvbf1SVG1wi+ZukEHueNkkmNma77ACZ2TatJ
	 zb25GXWThT3fPkmu1mqh24f0lWz7Vhf11xgw+Gd6oo7L6latDbAvq7EHh57QrK+7dE
	 0ojgf07VIie3GJvtVvOhIt2CR9pBPo2dsgWxCoxWRWlXxNSDB9sOzvDqfno+1sGg0L
	 U/IXp9oeS5dV5+8JG3HjkPFXFY9o6OR7eDrDbXSh1iYbNaFlqA4A33yj2lGC7ktObE
	 hW7kZQPqoToi8XypzdVUlVucvxGJbvPo8Rlt6EZ/H06K5MmRlVZY20nBKpDhi6Yq5e
	 AJEk0Gp0vtb9A==
Date: Thu, 10 Dec 2026 09:52:27 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jan Kara <jack@suse.cz>, Konstantin Adzer <info@massivetech.ru>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Dan Williams <djbw@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, Eric Van Hensbergen <ericvh@kernel.org>, 
	Latchesar Ionkov <lucho@ionkov.net>, Dominique Martinet <asmadeus@codewreck.org>, 
	Christian Schoenebeck <linux_oss@crudebyte.com>, David Sterba <dsterba@suse.com>, 
	David Howells <dhowells@redhat.com>, Marc Dionne <marc.dionne@auristor.com>, 
	Luis de Bethencourt <luisbg@kernel.org>, Salah Triki <salah.triki@gmail.com>, 
	Chris Mason <mason@kernel.org>, Ilya Dryomov <idryomov@gmail.com>, 
	Alex Markuze <amarkuze@redhat.com>, Xiubo Li <xiubo.li@clyso.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jan Harkes <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, 
	Nicolas Pitre <nico@fluxnic.net>, Tyler Hicks <code@tyhicks.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Yue Hu <zbestahu@gmail.com>, Jingbo Xu <jefflexu@163.com>, 
	Sandeep Dhavale <dhavale@google.com>, Hongbo Li <hongbohbli@tencent.com>, 
	Chunhai Guo <guochunhai@vivo.com>, Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Andreas Gruenbacher <agruenba@redhat.com>, 
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Mikulas Patocka <mikulas@artax.karlin.mff.cuni.cz>, 
	David Woodhouse <dwmw2@infradead.org>, Dave Kleikamp <shaggy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Tejun Heo <tj@kernel.org>, Trond Myklebust <trondmy@kernel.org>, 
	Anna Schumaker <anna@kernel.org>, Ryusuke Konishi <konishi.ryusuke@gmail.com>, 
	Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
	Joseph Qi <joseph.qi@linux.alibaba.com>, Heming Zhao <heming.zhao@suse.com>, 
	Mike Marshall <hubcap@omnibond.com>, Martin Brandenburg <martin@omnibond.com>, 
	Amir Goldstein <amir73il@gmail.com>, Anders Larsen <al@alarsen.net>, 
	Paulo Alcantara <pc@manguebit.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Bharath SM <bharathsm@microsoft.com>, Phillip Lougher <phillip@squashfs.org.uk>, 
	Zhihao Cheng <chengzhihao1@huawei.com>, Jori Koolstra <jkoolstra@xs4all.nl>, 
	Damien Le Moal <dlemoal@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>, 
	Johannes Thumshirn <jth@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, linux-doc@vger.kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, v9fs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-afs@lists.infradead.org, linux-kernel@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	ceph-devel@vger.kernel.org, codalist@coda.cs.cmu.edu, ecryptfs@vger.kernel.org, 
	linux-erofs@lists.ozlabs.org, linux-ext4@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net, fuse-devel@lists.linux.dev, gfs2@lists.linux.dev, 
	linux-um@lists.infradead.org, linux-mtd@lists.infradead.org, 
	jfs-discussion@lists.sourceforge.net, driver-core@lists.linux.dev, linux-nfs@vger.kernel.org, 
	linux-nilfs@vger.kernel.org, ntfs@lists.linux.dev, ntfs3@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev, devel@lists.orangefs.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, cgroups@vger.kernel.org
Subject: Re: [PATCH 3/3] fs: return ERR_PTR() from iget_locked() and friends
Message-ID: <20261210-kehrt-robust-unsummen-cc9d9d47c3b2@brauner>
References: <cover.1796132090.git.info@massivetech.ru>
 <367d7105e3efbc364ff4feb2facd723ad5ab0cc3.1796132090.git.info@massivetech.ru>
 <lsd3en6lubxzyaflppzwrtbvauggsvtt4735hxkqle6dfvu23v@inmq34ff5a73>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <lsd3en6lubxzyaflppzwrtbvauggsvtt4735hxkqle6dfvu23v@inmq34ff5a73>
X-Mailman-Approved-At: Fri, 11 Dec 2026 10:50:33 -0800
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:29:04PM +0100, Jan Kara wrote:
> Thanks for the patch! How did you generate it? I'm just slightly worried
> that merging this is error prone - if this patch races with anybody adding
> new user of these converted functions, we'll get mostly silent breakage.
> More robust would be to add a newly named function like iget5_locked_err()
> and iget_locked_err(), convert everybody and remove old functions, and then
> in the next release rename iget5_locked_err() and iget_locked_err() back.
> But I'm not sure if it's really worth the hassle - we don't get that many
> new iget users. I guess up to Christian how he feels about merging this.

That is an insane Cc/To list...

Whenever feasible we won't do incremental conversions anymore. Part is
LLMs now and the other part is that the actual conversion never happens
and we sit around with gazillion helpers. Let's just convert everyone in
one go. We don't get many new iget users. A new caller that still checks
for NULL is easy enough to catch in -next. I'd rather not carry *_err()
variants and then have the pinky-promise to fix it later.

