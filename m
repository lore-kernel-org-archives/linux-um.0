Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0503C606A682
	for <linux-um@archiver.kernel.org>; Fri, 11 Dec 2026 17:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VOSKTxSc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3MQiw3R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=l7WpmEiRbsV63buli2dlJVS+jQGgMCX/aTbR+JHigFc=; b=VOSKTxSckl3dqIZ4faV00Ukime
	JBXZZlivb1xSBMrH6WBhIIK4GfNJUo3txLhaWdDmPb8tdtHGxwkpUz7Ex5K3NQe1gzjdTda102JSH
	EBjgDUsZItbwwywt5uSuZQnxxIZmd/ZucjGaOz93/5wY9L9RFhg1hcPyy4++7wmQIby7EJhN2HYRg
	3/wZ6J/3CdN3gnpzzduBly7JJ6RSyaImQuMoE7FsMU+ABu7+kJJ+BMkHaO6J1QHoyPC7dv2sH9x2x
	GgnVHCuRFYVRjIsftaTsVw0m+9FjFH/DFXqxVE5jbDdP3o8TO0Rt959XeehC9s8sSIVsme4+VKB+S
	Y08/wTjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4uQ-00000001ZmQ-0pIT;
	Fri, 11 Dec 2026 17:59:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4uP-00000001ZmD-0ncg
	for linux-um@lists.infradead.org;
	Fri, 11 Dec 2026 17:59:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9077A44381;
	Fri, 11 Dec 2026 17:59:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797011992;
	b=XerqWMvn0gEEYOQi1CsvmbfS7J8LPWDtkh4fRJKXswC06utkqfuFkYTzwWTW6NzkzZXY
	 +Wh8JOYEgkrH57CkRhhukccmANrl3EN5K2nqzfeYSW+q2cII59nawfgKka+OSvVK609gf
	 msCJHNHGd1yK05gTazfOK03v26is41yt+JZLH1ml64QillJfCRSTnjNV3EKIFnOyKwVB3
	 5qo7QQ2DbuqMjwiQUzBt+BKml1bo/7w2KOAPd6/3vbjQkn2kktAZ2rCXaC6SS1/Rm6cTE
	 q6OUQPBJmx+kl9v/NjnFwy1vs2mhMzxyOX0Nn/DqvZZkkJg+yVRfRnkPDInGnS/FDRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797011992;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=l7WpmEiRbsV63buli2dlJVS+jQGgMCX/aTbR+JHigFc=;
	b=pHHouBQ8D5MFGdKfJ3cTueHy/XYN8itPovQjEEqDRQnxjUqq3+YSTLq8ZPxXeyveWrVy
	 cb/bxhsc9CrHMTbWJ75hY9lo6+0NUELRTCngFYrPvhON/Q7hMoq2laAETY6CD4wKKOAVx
	 itGzBGP4ApvP8yMbt7DMqWv35e17CNjnZsiCaysDCZZAKKVCU19bFtbW5MLZAo4uu471M
	 i3kOY1+RHo8uW7nBGLDiWColZV8iG/wL5wKZSR0ndADZaL3Y0/RNaoZxdGeo/v9+z8r3S
	 nDXaBmRet61NwA5dwCWHqMBxPaHFju797jWzDdEyJ9s4/69uW4mi7QgXEP3VaL8SvXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B56D91F01562;
	Fri, 11 Dec 2026 17:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011992;
	bh=l7WpmEiRbsV63buli2dlJVS+jQGgMCX/aTbR+JHigFc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=o3MQiw3R8keh75BPZjrsVnJPD2VVHnOJzIFzh/mCl/a25yttEVkviVb8gAkZCAujg
	 cEN38ohKBFHRERzglmv5eG4LGX9qK09J+pA4rQjey2Rt1sCVpsT9C+LMpuk5z17Ebn
	 zujJ/05UDHlB9XTyvJM65S3kK9WEJnwcN3qt7kdTM2jggWijujXtfjApKxg7CPCHh7
	 drA6IiSCApKiVc0UNLDgahuquQFLzJ5BXu6+/73slJZT1tSwX/skIbEieU04JjhW/0
	 5/ALl1HoS4ZNc0Vwi1i10Q7PkVWhHNg542uzBh7eEoxrviDMW2q4erdHAeKCdjHsOg
	 hMkmn7zhLyTcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 442445296E;
	Fri, 11 Dec 2026 17:59:51 +0000 (UTC)
From: Carroll Guertin via B4 Relay <devnull+cguertin.lattice-sys.com@kernel.org>
Subject: [PATCH 0/2] um: fail instead of hanging when the stub dies at
 start in seccomp mode
Date: Fri, 11 Dec 2026 09:59:46 -0800
Message-Id: <20261211-uml-seccomp-dead-stub-v1-0-2e4f85966eb1@lattice-sys.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABI6HGsC/yXMTQqDMBBA4avIrB1wQm3Bq4iLmEzaKfWHjBFBv
 HujLr/FezsoR2GFptgh8ioq05hBZQHuY8c3o/hsMJV5kiHCNPxQ2blpmNGz9ahL6pEeLzKVtyH
 UAXI7Rw6yXd+2u62p/7Jbzhkcxx9eWhk3eQAAAA==
X-Change-ID: 20261211-uml-seccomp-dead-stub-147120daff5f
To: Richard Weinberger <richard@nod.at>, 
 Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
 Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin@sipsolutions.net>, 
 Cong Wang <xiyou.wangcong@gmail.com>, linux-um@lists.infradead.org, 
 Carroll Guertin <cguertin@lattice-sys.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011990; l=2822;
 i=cguertin@lattice-sys.com; s=20261210; h=from:subject:message-id;
 bh=aB2BczxUEE4gPLz7Zgbkk2gIOtkPeBEuinC9cGlsd2M=;
 b=jA/bz/TA68sTftAfzNN1GqdVZC3pGGPYhszqhe1NbjbMbtqCi+UE4hxmFTDZ2czjCJ0N1dEMo
 SWNqpnggHJuBt4zTa2N9xXN7DOd3k5f61KihEPCblwyxJaZXANP7P22
X-Developer-Key: i=cguertin@lattice-sys.com; a=ed25519;
 pk=zuUN1EfRdGOhT9NGmmbpOspQGBTp0U4FuqDSCp7rU68=
X-Endpoint-Received: by B4 Relay for cguertin@lattice-sys.com/20261210 with
 auth_id=1829
X-Original-From: Carroll Guertin <cguertin@lattice-sys.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In seccomp mode, a stub that exits before it stops (for example
because the host refuses its execveat()) hangs UML: start_userspace()
waits on the futex with nothing left to wake it. ptrace mode fails
the same start with "Could not create userspace mm". Patch 2 makes
seccomp mode fail the same way.

Patch 1 fixes a use-after-free on that error path: the mm stays on
mm_list after it is freed. ptrace mode hits it today, and patch 2
would make seccomp mode hit it too, so it goes first.

Testing, on b3b75d4f18c4, x86_64, gcc 14, Linux 6.18 host, as an
unprivileged user. Reproducer: a launcher installs a seccomp filter
that answers EPERM to execveat() and then runs kunit.py, so every stub
exits with code 5 before it stops. KUnit config: KUNIT, KUNIT_TEST,
USERCOPY_KUNIT_TEST (75 tests; the four usercopy tests create a
userspace mm), with and without KASAN.

 - Without the series: in ptrace mode the four usercopy tests fail in
   under a second; in seccomp mode UML stops in the first of them
   until kunit.py's 120 s timeout. With KASAN, ptrace mode reports a
   slab-use-after-free write in init_new_context() into the freed
   mm_struct.
 - Patch 2 without patch 1: seccomp mode fails like ptrace mode, and
   KASAN reports the same use-after-free.
 - With the series: both modes fail the four tests in under a second,
   with no KASAN report. Without the filter, all 75 tests pass in both
   modes, with and without KASAN.
 - Each half of patch 2 alone: the return check alone still hangs.
   CLONE_PARENT_SETTID alone gets "Unexpectedly lost MM child!", but
   start_userspace() succeeds and the four tests pass on an mm whose
   stub is dead.

Not tested: CONFIG_SMP, a full userspace with init, 32-bit, clang.

Cong Wang's RFC "um: introduce pidfd_mmap()/pidfd_munmap() syscalls"
passes CLONE_PIDFD to this clone(). On the legacy clone() call it
returns the pidfd through the same argument as CLONE_PARENT_SETTID,
so if both land, one of them needs clone3().

Claude Code (model Claude Opus 5.5) found the cause of the hang, after
my own kernel-testing setup showed it in a test run of my previous UML
patch, and wrote both changes, their changelogs and the reproducer. I
reviewed the changes and the test logs.

---
Carroll Guertin (2):
      um: remove the mm from mm_list when init_new_context() fails
      um: fail start_userspace() when the stub dies in seccomp mode

 arch/um/kernel/skas/mmu.c       |  3 +++
 arch/um/os-Linux/internal.h     |  2 +-
 arch/um/os-Linux/skas/process.c | 23 ++++++++++++++++-------
 3 files changed, 20 insertions(+), 8 deletions(-)
---
base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
change-id: 20261211-uml-seccomp-dead-stub-147120daff5f

Best regards,
--  
Carroll Guertin <cguertin@lattice-sys.com>



