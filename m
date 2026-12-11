Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B270E606A686
	for <linux-um@archiver.kernel.org>; Fri, 11 Dec 2026 17:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2yMwWpbN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZbBss8R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZVjh3kCHvVyrFL0W13xXllYGDs4m0+j0DWJsgauTkW4=; b=2yMwWpbNDVcnzbXEBMeeUs+dOK
	Y/ig4F8fr17qHsspvBjQhN/18VQer0dPx5kO+H4xQX9Vd5gZkwx4oxhC1cWb34rry1RAG6D7K9Z6F
	jISGdseZoOc8OFKXlJckKm28m8cKO7dJUuvcoCwgPJHPtorvzSUtiW8OqUW1O82jI6D3RFv/X1qle
	At+Wt7Peg0hBlHShx41kHEdKtUf5fnndjAEy43EaAKV8VfHBPZFB5F17sdsthiicf++GyNuZjWoOv
	J/+BrHUzQe/dtRbL2woEoSM4idQF+VZQb74yVIZ3rOhRuTODEVqlCpk3h/RfK9F5ud0RGRg/5WMc3
	0vrIJmoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4uR-00000001Zmv-1yXV;
	Fri, 11 Dec 2026 17:59:55 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4uQ-00000001ZmP-1Hgd
	for linux-um@lists.infradead.org;
	Fri, 11 Dec 2026 17:59:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 74D0F6116B;
	Fri, 11 Dec 2026 17:59:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797011993;
	b=zh7SltYej0HANyUQ1WZO7Hhj/Ck7d3C9JgtNdPNmXzx3ex7msqozl/0Bo/yY1iLjIsua
	 s0MuVI5Ashr3Ng1etb31pfVilzSlaPN0sGtGnWAqMESG+cy7KRb2YcQzEK9IDo7Hhv89G
	 qKVQ7fsJIV4pHNEH+1mKwomTJ7jdQfJhbtT8Mi9JJHVWENwyiHQrXO3hLX+nIc6+I7oCd
	 uBNMVijXJn75qCDJ/Im7EIBe75VDbSiaK2/CC4xJJ4q/cEyRInO4TB1AWMmO2vmKjJ7ru
	 gDwjf8Ewwt6U2pRMLdk/XqYqcugYToYd7cDgyQ9hIa3+o1svHI7jTviYAcgRf+8hnSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797011993;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZVjh3kCHvVyrFL0W13xXllYGDs4m0+j0DWJsgauTkW4=;
	b=xde0YgxuzvXYyp+br2mI+tAaS1JKg2np3DrPDwexWHhgU6Ac04Y/ajTGe0eFxEvvnGL0
	 nzOw5Q3VTdsYW4p827KHtbxgxZpxu/3lNROpbvSOq6bF9OBoMNj1qWDLFh/ZCRD6NPdud
	 AY+Lm4PZp9Cu8wozYT2oFfDp+hhbFa56myEI3xPEz+Bf/GZn0u/pXg6Pf2NN5tSptcTHo
	 g5zAv6bMsquuTFO7apMI2DyUDaMKADb6CLRJzfK1W7l4yhMDhsrWN+od3Grq0zcd94w03
	 hCRHO28HOiKca6VytyxwR4aedhLYk/OYSol5tEPvZ9OsJsUxELdssXPlvbGVU0TLzNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 481171F01564;
	Fri, 11 Dec 2026 17:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011993;
	bh=ZVjh3kCHvVyrFL0W13xXllYGDs4m0+j0DWJsgauTkW4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XZbBss8RLO+KlkKZaJT7+Sk+3phjbzZSaDXh2CIAODTpE3WNdTqyxrvmn0OyvOnGS
	 Uki2AXsQLvZBiBSlTcHh/a5U+IRE8CCL2+Tvk/ILbWgyKPcxLjL+uat5HSFiK1iUeW
	 s+BmtdwVO5nDwgm4hPLiXbBW6M6b7VoH2FsBp19jKIrAuCNdAr1hmBO29XlCciudeh
	 fXtVue584obrqjFG0NHnTH6O1Wr9P9TcDNCXPkZqhxXhB5zH/IP/nfLSmx9XkyyO1j
	 vzCDzU0d01bMAA4FzcbOd+NEnRga3PNDvJMWaOK0NBtIbQsTotISO+oih2l/ObhGVO
	 1ZbgT/kQtC/FA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C89E05297D;
	Fri, 11 Dec 2026 17:59:51 +0000 (UTC)
From: Carroll Guertin via B4 Relay <devnull+cguertin.lattice-sys.com@kernel.org>
Date: Fri, 11 Dec 2026 09:59:48 -0800
Subject: [PATCH 2/2] um: fail start_userspace() when the stub dies in
 seccomp mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-uml-seccomp-dead-stub-v1-2-2e4f85966eb1@lattice-sys.com>
References: <20261211-uml-seccomp-dead-stub-v1-0-2e4f85966eb1@lattice-sys.com>
In-Reply-To: <20261211-uml-seccomp-dead-stub-v1-0-2e4f85966eb1@lattice-sys.com>
To: Richard Weinberger <richard@nod.at>, 
 Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
 Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin@sipsolutions.net>, 
 Cong Wang <xiyou.wangcong@gmail.com>, linux-um@lists.infradead.org, 
 Carroll Guertin <cguertin@lattice-sys.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011990; l=3740;
 i=cguertin@lattice-sys.com; s=20261210; h=from:subject:message-id;
 bh=AjoqFZGbr520mdawd2OhXHqqBfNoUn9CaILeP3cx3y0=;
 b=Qft/BQrWAl6ZYDmNwqQzUj6JcjVcWvY2E9nAmXC+VEaExk3Y0TQLZrw3stDfAq6umR/lgvewv
 Ba1B8uCYstlDXWGIc4qCEJY6rCPYGNfdNn6NgGiMwt3ynzdcytTnCce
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

In seccomp mode, a stub that exits before it stops makes UML wait on
the futex forever, where ptrace mode fails the new mm with -EINVAL
("Could not create userspace mm"). There are two causes.

First, the stub is started with CLONE_VFORK, so clone() returns only
after the child has called execveat() or exited. If it exited, SIGCHLD
arrives before start_userspace() has stored the PID in mm_id->pid, so
mm_sigchld_irq() reaps the child without finding its mm, and nothing
wakes the futex. Pass CLONE_PARENT_SETTID so that the kernel stores the
PID before the child runs.

Second, when the death is noticed, wait_stub_done_seccomp() prints an
error and returns, but start_userspace() ignores it and returns 0 for
an mm that has no process. Return an error from
wait_stub_done_seccomp() and fail start_userspace() with it.

Fixes: 406d17c6c370 ("um: Implement kernel side of SECCOMP based process handling")
Signed-off-by: Carroll Guertin <cguertin@lattice-sys.com>
---
 arch/um/os-Linux/internal.h     |  2 +-
 arch/um/os-Linux/skas/process.c | 23 ++++++++++++++++-------
 2 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/arch/um/os-Linux/internal.h b/arch/um/os-Linux/internal.h
index bac9fcc8c..b06223707 100644
--- a/arch/um/os-Linux/internal.h
+++ b/arch/um/os-Linux/internal.h
@@ -26,7 +26,7 @@ int timer_alarm_pending(void);
  * skas/process.c
  */
 void wait_stub_done(int pid);
-void wait_stub_done_seccomp(struct mm_id *mm_idp, int running, int wait_sigsys);
+int wait_stub_done_seccomp(struct mm_id *mm_idp, int running, int wait_sigsys);
 
 /*
  * smp.c
diff --git a/arch/um/os-Linux/skas/process.c b/arch/um/os-Linux/skas/process.c
index bca05a5a7..28ec7bdd2 100644
--- a/arch/um/os-Linux/skas/process.c
+++ b/arch/um/os-Linux/skas/process.c
@@ -147,7 +147,7 @@ void wait_stub_done(int pid)
 	fatal_sigsegv();
 }
 
-void wait_stub_done_seccomp(struct mm_id *mm_idp, int running, int wait_sigsys)
+int wait_stub_done_seccomp(struct mm_id *mm_idp, int running, int wait_sigsys)
 {
 	struct stub_data *data = (void *)mm_idp->stack;
 	int ret;
@@ -236,7 +236,7 @@ void wait_stub_done_seccomp(struct mm_id *mm_idp, int running, int wait_sigsys)
 		goto out_kill;
 	}
 
-	return;
+	return 0;
 
 out_kill:
 	printk(UM_KERN_ERR "%s : failed to wait for stub, pid = %d, errno = %d\n",
@@ -244,6 +244,8 @@ void wait_stub_done_seccomp(struct mm_id *mm_idp, int running, int wait_sigsys)
 	/* This is not true inside start_userspace */
 	if (current_mm_id() == mm_idp)
 		fatal_sigsegv();
+
+	return -EINVAL;
 }
 
 extern unsigned long current_stub_stack(void);
@@ -474,10 +476,15 @@ int start_userspace(struct mm_id *mm_id)
 	if (using_seccomp)
 		proc_data->futex = FUTEX_IN_CHILD;
 
-	mm_id->pid = clone(userspace_tramp, (void *) sp,
-		    CLONE_VFORK | CLONE_VM | SIGCHLD,
-		    (void *)&tramp_data);
-	if (mm_id->pid < 0) {
+	/*
+	 * With CLONE_VFORK, clone() only returns after the child has called
+	 * execveat() or exited. Use CLONE_PARENT_SETTID so that the PID is
+	 * stored before the child runs and the SIGCHLD handler can find the
+	 * mm if the child dies early.
+	 */
+	if (clone(userspace_tramp, (void *)sp,
+		  CLONE_VFORK | CLONE_VM | CLONE_PARENT_SETTID | SIGCHLD,
+		  (void *)&tramp_data, &mm_id->pid) < 0) {
 		err = -errno;
 		printk(UM_KERN_ERR "%s : clone failed, errno = %d\n",
 		       __func__, errno);
@@ -485,7 +492,9 @@ int start_userspace(struct mm_id *mm_id)
 	}
 
 	if (using_seccomp) {
-		wait_stub_done_seccomp(mm_id, 1, 1);
+		err = wait_stub_done_seccomp(mm_id, 1, 1);
+		if (err)
+			goto out_kill;
 	} else {
 		do {
 			CATCH_EINTR(n = waitpid(mm_id->pid, &status,

-- 
2.43.0



