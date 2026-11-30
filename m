Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B5F606A332
	for <linux-um@archiver.kernel.org>; Mon, 30 Nov 2026 14:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=023GOki+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:In-Reply-To:Date:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VihrkhNlqC4AdHtPmWcKs+Nb8ujHu/eqXaVGoUktiE8=; b=023GOki+igCEcILEWVcRztszKR
	F2qnzUP0nFAtUFAWO6q9WwILZbgCtu2LOfKY0Ww6ZDLY9jHLT5eXdDEdnTB3bVubVQW9rvDKfk0YX
	z+/cpLO5+GfgA4ibHNywwS9cC2TG6GywEusaPm76nIBZ6K5yWHp4zYfmPryEmJPMNwdm4fVLdDALf
	EDefupMO1qGfqwUPPEkAeii1jQ2YuGnkUxmZgYxE7L9TYhkuVdVEV3M6/pKHncIsC0Q/HD2GmFyua
	ILU0rl9VYh8ISQzrvCJFzhzVDWihLEpY6eAve5q/1SXZ4IBnejb2IJlkp9SW4OC4Kyz3K5Jc08pmW
	mA8E5evg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2BC-00000004qNu-2iRJ;
	Mon, 30 Nov 2026 14:16:30 +0000
Received: from mail-oo1-f71.google.com ([209.85.161.71])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2B8-00000004qMy-1Eom
	for linux-um@lists.infradead.org;
	Mon, 30 Nov 2026 14:16:29 +0000
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71b793871dcso5468720eaf.2
        for <linux-um@lists.infradead.org>; Mon, 30 Nov 2026 06:16:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048183; x=1796652983;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VihrkhNlqC4AdHtPmWcKs+Nb8ujHu/eqXaVGoUktiE8=;
        b=XXNgyziVZTS4fifN1BBRbiUj/mk6av+B2cL7IMsFyrd4XxTCAlQ0JEUHjnz5k5uMuo
         W6PUAdgbIswDpD+JNaakMSp3X8oStjDqgf+EH1zU0B9XjLZ4pwWuF/Wq6DDZ5hR/5Z1o
         VA/pR82vrrhCs0KF5GShd0/UT5ylxS2y3PO0ASQahhD2accgkcD431rnz+OVpB1T9934
         mTf4/nkY0h1McVoOTsgSxjCL7ouCG/oKz2KXHUr5jg25bJJJ4Mg6PCqfvw6d4CBF7Id+
         nqxSK5AyS0XY3RBaJEVR4sMr2cTqfrmqtdpivvQ2RXMZfbtW9z0k0D/4w5ddBBZYkfAQ
         jCAg==
X-Forwarded-Encrypted: i=1; AL+hErFxQg7KPzTTrlrHdSFHXEzThcblyWRySNCkRxq8HX71S+BDktRvJFnoD3lieQXRXapha54Nh1J3LA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+D473VKJ/ngkwopzhMFFLV7/ycf8ONEC9lpnBW7cFkvZJw3uRz
	IFoKZ9xZe7fBjgoQygbEg+eTndmlarsM4f5yNYtZNpIbqZvkvaqrtp3v5/iEXvfvR8SAXVKd3Do
	W119e6qr5W4RSJRbGNx5V1JI94wtKqOdoPqtGreYAhMr1DxTyEGXdXlHPCtY=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6820:f026:b0:716:c0d5:2cfb with SMTP id
 006d021491bc7-71b39298da1mr26818950eaf.6.1796048183241; Mon, 30 Nov 2026
 06:16:23 -0800 (PST)
Date: Mon, 30 Nov 2026 06:16:23 -0800
In-Reply-To: <20261125034543.4084039-1-neilb@ownmail.net>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b0d8537.3ba11d86.1c9c77.000f.GAE@google.com>
Subject: [syzbot ci] Re: multiple-filesystems: prepare for changes to VFS locking
From: syzbot ci <syzbot+ci3daedbf6bd424b1a@syzkaller.appspotmail.com>
To: amir73il@gmail.com, anton.ivanov@cambridgegreys.com, brauner@kernel.org, 
	coda@cs.cmu.edu, codalist@coda.cs.cmu.edu, dhowells@redhat.com, jack@suse.cz, 
	jaharkes@cs.cmu.edu, jlayton@kernel.org, johannes@sipsolutions.net, 
	linux-afs@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-um@lists.infradead.org, 
	marc.dionne@auristor.com, neilb@ownmail.net, richard@nod.at, 
	viro@zeniv.linux.org.uk
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_061626_331800_E5B41832 
X-CRM114-Status: UNSURE (   7.60  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

syzbot ci has tested the following series

[v3] multiple-filesystems: prepare for changes to VFS locking
https://lore.kernel.org/all/20261125034543.4084039-1-neilb@ownmail.net
* [PATCH v3 01/11] coda: don't d_drop() early.
* [PATCH v3 02/11] hostfs: don't d_drop() before d_splice_alias() in hostfs_mkdir()
* [PATCH v3 03/11] afs: don't unhash/rehash dentries during unlink/rename
* [PATCH v3 04/11] afs: use d_splice_alias() in afs_vnode_new_inode()
* [PATCH v3 05/11] afs: use d_alloc_trylock in afs_sillyrename()
* [PATCH v3 06/11] afs: use d_duplicate()
* [PATCH v3 07/11] Revert "VFS: Add LOOKUP_SHARED flag."
* [PATCH v3 08/11] VFS: use d_alloc_parallel() in lookup_one_qstr_excl().
* [PATCH v3 09/11] VFS: drop parent lock across d_alloc_parallel() in d_add_ci()
* [PATCH v3 10/11] procfs: drop parent lock for d_alloc_parallel() in iterate_shared()
* [PATCH v3 11/11] afs: lookup_atsys to drop and reclaim lock.

and found the following issue:
WARNING in __d_instantiate

Full report is available here:
https://ci.syzbot.org/series/40059ff9-f889-41eb-a302-2ab5cd7cd35d

***

WARNING in __d_instantiate

tree:      axboe
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/axboe/linux.git
base:      4843f6873f7c4835e62f2c73ba0fd538e57a2f22
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/1d6773c5-8ff3-4a0a-b3eb-badd244c6084/config
syz repro: https://ci.syzbot.org/findings/f0199f29-199e-4349-9992-9ba3c3f1f339/syz_repro

EXT4-fs (loop0): mounted filesystem 00000000-0000-0000-0000-000000000000 r/w with ordered data mode. Quota mode: journalled.
fscrypt: AES-256-CBC-CTS using implementation "cts-cbc-aes-lib"
------------[ cut here ]------------
d_in_lookup(dentry)
WARNING: fs/dcache.c:2261 at __d_instantiate+0x3f4/0x700 fs/dcache.c:2261, CPU#0: syz.0.17/5910
Modules linked in:
CPU: 0 UID: 0 PID: 5910 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:__d_instantiate+0x3f4/0x700 fs/dcache.c:2261
Code: 03 41 80 f6 01 41 0f b6 ce c1 e1 0d 09 c1 89 0b 48 83 c4 10 5b 41 5c 41 5d 41 5e 41 5f 5d e9 13 0b b2 09 cc e8 ed f8 6c ff 90 <0f> 0b 90 e9 7f fd ff ff e8 df f8 6c ff 41 81 cc 00 00 01 00 e9 34
RSP: 0018:ffffc90003ae7bc0 EFLAGS: 00010293
RAX: ffffffff825c4293 RBX: ffff888118881a00 RCX: ffff88816df90000
RDX: 0000000000000000 RSI: 0000000001000000 RDI: 0000000000000000
RBP: 0000000001000000 R08: 0000000000000003 R09: 0000000000000004
R10: dffffc0000000000 R11: fffff5200075cf70 R12: 0000000000100000
R13: dffffc0000000000 R14: ffff88811e3341b0 R15: ffff88811e3341b4
FS:  00007ffa59ce46c0(0000) GS:ffff88818bdec000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000000000000000 CR3: 0000000118096000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 d_instantiate_new+0x8c/0x270 fs/dcache.c:2319
 ext4_mkdir+0x92a/0xce0 fs/ext4/namei.c:3048
 vfs_mkdir+0x452/0x6d0 fs/namei.c:5443
 filename_mkdirat+0x284/0x5b0 fs/namei.c:5476
 __do_sys_mkdirat fs/namei.c:5497 [inline]
 __se_sys_mkdirat+0x35/0x150 fs/namei.c:5494
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7ffa58da89c7
Code: 00 66 90 48 89 f2 b9 00 01 00 00 48 89 fe bf 9c ff ff ff e9 db f7 ff ff 66 2e 0f 1f 84 00 00 00 00 00 90 b8 02 01 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffa59ce3e58 EFLAGS: 00000246 ORIG_RAX: 0000000000000102
RAX: ffffffffffffffda RBX: 00007ffa59ce3ee0 RCX: 00007ffa58da89c7
RDX: 00000000000001ff RSI: 0000200000003740 RDI: 00000000ffffff9c
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000200000003740
R13: 00007ffa59ce3ea0 R14: 0000000000000000 R15: 0000000000000000
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

