Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA1F606A682
	for <linux-um@archiver.kernel.org>; Fri, 11 Dec 2026 17:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XJThX1JW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIovINsD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fV0evffgB/xrZ4reIcY04ZTUYuRc/DkU6cChmDOGquU=; b=XJThX1JWUmLgBSn5H40CLW+W0f
	a4dGKokyh40GHVS27u+OvGHF3u/JQETsGlFNmVkhBoZIxWblXnkfe8+pEtOXmQLITcjm3kjC1aH1Q
	vRk6AoZ+zddElyXj58vLuYpVrugtwZ7SzjcZL/7Gm81C1sEFafOSWr2oug/QitUZUqIXUu1YVdScv
	XZSCZBE8oo1g8S20bnZxswsXsXR5SrQuppyV2OSmJwYOdwd1EFYw7AH9noFt4F3l9ZcvdG7kWvfT8
	pw56JlgyDsIHrvAbA8/1IISSaZeSmIVF/ykou4KPnlIYTmvCsR2q6xPuhF3BusEqLg31h1I+pJyaJ
	7hWJxygA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4uR-00000001Zmm-1a4l;
	Fri, 11 Dec 2026 17:59:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4uQ-00000001ZmM-0375
	for linux-um@lists.infradead.org;
	Fri, 11 Dec 2026 17:59:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1ABD960D8E;
	Fri, 11 Dec 2026 17:59:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797011992;
	b=Y4JBGP7FxF1MFljusH8kWeztykc5rmAB3KmTV+cbRT86GCQYvlZzxWMSS4yRxTWX5nJ1
	 CPsSPvvSfaI+ENxhSO54DPudtQiYISmm6a7GnXU3caHxZJTrnc/E+3KVVKT8D1E8F9tkm
	 h7oUfIBf83rF0FyB1J9GYE0SB+whujaBsmURjKa9uwBLuruTxBNofE6IZtXZeyW7BAJGK
	 8PQuk6TmUQ91Tj6aEtcm5NXCNihDqhLjyhiXRBnNzsjDTi+isvKmo3eTP8p5oSyiqVld4
	 Il+MzRAMUdhwt7FQJ15hZ40Ma94p2s2hgr1qVHRbPc42c/cWi36AMDI7w5fO0TwfGkA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797011992;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fV0evffgB/xrZ4reIcY04ZTUYuRc/DkU6cChmDOGquU=;
	b=jRqT9a4j2sMW1gtWwEbUEjGodqXZv/r5n+eOt39cvooifQSBocgUWSUt6rw0qiyr2GCW
	 Usxm31vFNqsDSRt9O14KA80GX955G9XLk18weviBQmosTOcw/pCaPSpfQdPiuy12+Aogs
	 sb6tSt/5ixkVXs8LXTNNqnk+dufHb026JTXO6evthgdNseMc07HTsOmFZnR6IRESn644V
	 SJAmspCeRqnsNsKjcK8PUR1Fa/XlmIRMZ1w4VXGjBWcIFBwD6U3MGweKnkMzGceubFuxl
	 kR2XIexVYeE5FUP19l4GI+r2iRcF+MCIrZXmNUFsF8MOwJaIA4mL2QGJmWOzkPA/8GA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1865A1F01563;
	Fri, 11 Dec 2026 17:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011992;
	bh=fV0evffgB/xrZ4reIcY04ZTUYuRc/DkU6cChmDOGquU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dIovINsDn6OVzm/JMVnu3vClKYRCa2LJ8u/GlwBwuwhpdmD0lg7Vh0NNKukXQTnz7
	 +/ejUpj+LdzJ6Y9ZZA+i2U2+fDA4NimWZlTg+lH4qODfuvHfd/HiPZRO8hsA9NKCEH
	 RJ2/qFndlOiPtcxTNPZ3E+u07xKP/0lPpWldr7emVxjx4dafZxLgjRWtIiin3I6mJG
	 a4llrahvGRje3omftCT+Bbn4A4scsTzgBcecezvVrXAd7FBuqwifG7TzJA0lQwy1Cm
	 QUWAH/XXjC/J0Kw2a8Ob9QpSBYct0bhyHjHbiutNjNguUnp54qSEeiyamOVwhdRFVM
	 8GH3uds5A2aYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9A13252981;
	Fri, 11 Dec 2026 17:59:51 +0000 (UTC)
From: Carroll Guertin via B4 Relay <devnull+cguertin.lattice-sys.com@kernel.org>
Date: Fri, 11 Dec 2026 09:59:47 -0800
Subject: [PATCH 1/2] um: remove the mm from mm_list when init_new_context()
 fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-uml-seccomp-dead-stub-v1-1-2e4f85966eb1@lattice-sys.com>
References: <20261211-uml-seccomp-dead-stub-v1-0-2e4f85966eb1@lattice-sys.com>
In-Reply-To: <20261211-uml-seccomp-dead-stub-v1-0-2e4f85966eb1@lattice-sys.com>
To: Richard Weinberger <richard@nod.at>, 
 Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
 Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin@sipsolutions.net>, 
 Cong Wang <xiyou.wangcong@gmail.com>, linux-um@lists.infradead.org, 
 Carroll Guertin <cguertin@lattice-sys.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011990; l=1126;
 i=cguertin@lattice-sys.com; s=20261210; h=from:subject:message-id;
 bh=MguGnMC3DMbNYa7pH8gZ4pbksINOt/kqot/dl2NMDvQ=;
 b=HoeA0CRBpoEpa/wu0PBnN7z3V7r2I99HJo5b/j6rwCQUOSwf0Z0Qyt8IqbTc2KDbtp2QZDH+t
 uEiwmt8IcmwC2CcpukuADhdmlrAB63vly9PYNcSJKRM+gNiBLhKe3+T
X-Developer-Key: i=cguertin@lattice-sys.com; a=ed25519;
 pk=zuUN1EfRdGOhT9NGmmbpOspQGBTp0U4FuqDSCp7rU68=
X-Endpoint-Received: by B4 Relay for cguertin@lattice-sys.com/20261210 with
 auth_id=1829
X-Original-From: Carroll Guertin <cguertin@lattice-sys.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-um@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-um.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-um/>
List-Post: <mailto:linux-um@lists.infradead.org>
List-Help: <mailto:linux-um-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-um>,
 <mailto:linux-um-request@lists.infradead.org?subject=subscribe>
Reply-To: cguertin@lattice-sys.com
Sender: "linux-um" <linux-um-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Carroll Guertin <cguertin@lattice-sys.com>

init_new_context() adds the new mm to mm_list before it calls
start_userspace(), so that the SIGCHLD handler can find the mm if its
stub dies. If start_userspace() fails, the error path frees the stub
data pages and returns the error, but leaves the mm on the list. The
caller then frees the mm, and the next list_add() to mm_list or the
next walk of it in mm_sigchld_irq() touches freed memory.

Take the mm off the list on the error path.

Fixes: 8420e08fe3a5 ("um: Track userspace children dying in SECCOMP mode")
Signed-off-by: Carroll Guertin <cguertin@lattice-sys.com>
---
 arch/um/kernel/skas/mmu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/um/kernel/skas/mmu.c b/arch/um/kernel/skas/mmu.c
index facb88d1e..f540c4bd7 100644
--- a/arch/um/kernel/skas/mmu.c
+++ b/arch/um/kernel/skas/mmu.c
@@ -97,6 +97,9 @@ int init_new_context(struct task_struct *task, struct mm_struct *mm)
 	return 0;
 
  out_free:
+	scoped_guard(spinlock_irqsave, &mm_list_lock)
+		list_del(&mm->context.list);
+
 	free_pages(new_id->stack, ilog2(STUB_DATA_PAGES));
  out:
 	return ret;

-- 
2.43.0



