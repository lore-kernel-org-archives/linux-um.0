Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E369D606A31A
	for <linux-um@archiver.kernel.org>; Thu, 10 Dec 2026 22:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zdxftzur;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JIAdkW+U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0rjm3GLsvfgAZ/bzkT/vozm3bgQ8qqvaKDS64B5/SRI=; b=zdxftzurhHRJ5+aEbwgBj6u1ZG
	cqTPX3l0evXYg2axTrwZp7sr5jnGI+1qQhvAzIAfSyO3KxGwCH8i5bbmk5imBGY25ICnSlc8Sxjrg
	NS4HhllENsCtAizGAUNHc6wvKcF0rnjbkfM4sx48QtQgse7naNZdVim/gv4RU7YG2EHuYZZluP9sv
	7XITTIIzJDAX3cC9N0ad9NT+HOTEEIRszBCDyNFYNKvCBpeGTU8S5PEINmvUQM1EhfHBKB+ZW23wX
	ouHrlk7B+09yyeBDDeuk6UeZwg/iCikDXyQMuOvt/3WlFoyGzwkUSIvWdvuVtzdCxFdhxOmcIl6rs
	uIDtKtpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbn5K-0000000GoTa-3MBr;
	Thu, 10 Dec 2026 22:57:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbn5J-0000000GoTK-0Nls
	for linux-um@lists.infradead.org;
	Thu, 10 Dec 2026 22:57:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F1E5600EB;
	Thu, 10 Dec 2026 22:57:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796943475;
	b=MMxr21GO7Y/etQ/G40deXwQitrdLdjMOiC+gw/1Mp1+XXVaJ+krgzDAOGO+R+c6V/roZ
	 xLl8czUvErssq1FqapQZPkUS4l3YNQ1gFdKIz8KNGxknwxFSaHmbEfy7AYPZHqpQ2Ggtz
	 y/osdH8XSdnxFCUFJYJm68Pa4g+rsE/9I8j24JGXRkVowDXLfa3L83xHZlqZY0EsnbexV
	 HOOp5WDH80vBD3qNhhUNU7z7pVDBCdmxs6aejhZbrRuPfeV90bfc3O6K5gOZIiHc3iUN2
	 JBg7fzdF7UXCXNSMXA2rVCE67NEEw4xtrnavF9SgzH0M1NpqjC4r0AoXYPpX+eRM98g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796943475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0rjm3GLsvfgAZ/bzkT/vozm3bgQ8qqvaKDS64B5/SRI=;
	b=sMCH6ED0YiyGkh3fTLP/w6ZYkmPQpZQ8GPdwL487qRLmQXTDu/+JX3wLE9zKKp8EejZb
	 CYRF8SXMthAUGoY9ko8/UnY2803BzwMRvxnERGNtSlDkBV4hz/5njo8TlGIGSZLpICZ5K
	 Ezmhe4Iza0cd59HoU160dPx8rRnH0bNXfRIHMGjCvY+vpq56tc1300/dTmOd1RFfhEqKW
	 j0h6Bctn5LSTNIDIYvi0m2Vh/oxs0Jm0e+lkEOL7n6i7VHN3A+0sF5BAlB7F2BZC/GCKm
	 Pct68h4Aa0BWJ7wSrjWWywEE/2Qt1nF0rvwzU6v3TXaAJxbDNbLiR0mR7PnIP5m/1OA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B2CE1F00936;
	Thu, 10 Dec 2026 22:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943475;
	bh=0rjm3GLsvfgAZ/bzkT/vozm3bgQ8qqvaKDS64B5/SRI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=JIAdkW+UOWs6dKePvl0IA3IqeKbfJt/YpPs+o58Tk80YWpWhsd//zEJoL/ryOyY7Q
	 /8wQ3XgNUpi7RPkPT1vHveP7TROfEC1gdJ12f8HuaC4tCm/W/N++3x0j4aKO4gAbOX
	 P4EqbSA7PrQxYwhaNk60lXYEgpiRl/MiLFM3+R2joepl1YzMG9ZlNI3UV3daQhq0Ol
	 pX3JLZYFsEyuWzfdw7xbbNLzV8tBtOGJ/njUlUFhKtoUNUWkOYWZ4P5Egp1C8x5R5o
	 1+HNwaK2Wki4KSIzhglUGo61ErOMAgIsXCrp3up4K37FOwQjcXgJAwlsk0/Y4ChCeV
	 TxGfbbtkVRvzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BCA345234B;
	Thu, 10 Dec 2026 22:57:54 +0000 (UTC)
From: Carroll Guertin via B4 Relay <devnull+cguertin.lattice-sys.com@kernel.org>
Date: Thu, 10 Dec 2026 14:57:43 -0800
Subject: [PATCH] um: retry stub memfd creation without MFD_EXEC on EINVAL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-uml-mfdexec-v1-1-3a98b57a5338@lattice-sys.com>
X-B4-Tracking: v=1; b=H4sIAGYuG2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3dLcHN3ctJTUitRkXYM0g7TE1FQTC4s0QyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBVu+pnbwAAAA==
X-Change-ID: 20261210-uml-mfdexec-0f0faee488f1
To: Richard Weinberger <richard@nod.at>, 
 Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
 Johannes Berg <johannes@sipsolutions.net>
Cc: Benjamin Berg <benjamin@sipsolutions.net>, linux-um@lists.infradead.org, 
 Carroll Guertin <cguertin@lattice-sys.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796943474; l=4488;
 i=cguertin@lattice-sys.com; s=20261210; h=from:subject:message-id;
 bh=/rzZe0xksZZwRYXaKrFL3ZtNrDZH1WjbMBZfHPyDEBs=;
 b=4xgt3WkvjpsEUgX3gNPqiHB0IEzScPWmYFW69HSn3GavuDgjs5iZhJf91hW+OuPuiTBIOxYsF
 +Duv4JrmikhATL3SKdvjbXG4iXWzeLWfEnWOkVZYLfSoDq9vPquP18K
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

Since commit 32e8eaf263d9 ("um: use execveat to create userspace
MMs"), UML creates the memfd for its userspace stub with MFD_EXEC.
Hosts that do not know that flag, Linux before 6.3 and gVisor, reject
it with EINVAL. UML then writes the stub to an unlinked temporary file
instead, which cannot be sealed, and prints "Could not create
executable memfd, using temporary file!" on every boot.

A memfd is executable on those hosts without the flag, so retry
without MFD_EXEC on EINVAL. EINVAL can also come from a seccomp filter
on a newer host, where vm.memfd_noexec=1 or 2 makes the flagless memfd
non-executable, so keep the retried memfd only if it has the owner
execute bit and use the temporary file otherwise.

This is a cleanup: UML already ran on these hosts through the
temporary-file fallback.

Signed-off-by: Carroll Guertin <cguertin@lattice-sys.com>
---
Testing: a KUnit kernel holding KUnit's own tests and the usercopy
tests (which create a userspace mm and so start the stub), in UML's
ptrace and seccomp modes, without and with this patch, and with the
retry alone (no execute-bit check), on 17e6e84b2d0a. The runs without
gVisor were on an x86_64 Linux 6.12 VM as an unprivileged user, the
gVisor ones on an x86_64 Linux 6.18 host. Every run passed all 75
tests (73 pass, 2 skip) unless stated:

 - No filter: the first memfd_create() succeeds; no message in all
   three.
 - A seccomp filter answering EINVAL to MFD_EXEC: without the patch,
   the message above; with it, and with the retry alone, no message.
 - vm.memfd_noexec=2 (MFD_EXEC refused with EACCES): the message, so
   the temporary file, in all three.
 - The EINVAL filter with vm.memfd_noexec=1 and with =2: the message
   without the patch and with it. With the retry alone, no message:
   the non-executable memfd is kept and the stub does not start. In
   ptrace mode the four usercopy tests fail ("Could not create
   userspace mm"); in seccomp mode the kernel stops in the first of
   them until KUnit's 120 s timeout.
 - gVisor (runsc release-20261116.0): without the patch, the message;
   with it, and with the retry alone, no message. gVisor's strace of
   the patched kernel shows memfd_create(0x13) fail with EINVAL,
   memfd_create(0x3) succeed with mode 0777, F_ADD_SEALS succeed and
   the stub executed from /memfd:uml-userspace.

vm.memfd_noexec was set inside a private pid namespace, where Linux
6.3 and later scope it; the host's value stayed 0.

It was not tested on a real host older than 6.3: the seccomp filter
imitates only its answer to this one call.

Claude Code (model Claude Opus 5.5) wrote the change, the changelog
and the test scripts; the tests themselves are upstream KUnit's. I
asked it to find out what UML needs to run KUnit inside gVisor, then to
prepare this change for upstream. Claude Fable 5.2, GPT-6 Astra
(through Codex) and Microsoft MAI Code 2 (through GitHub Copilot)
reviewed a first version, which retried without checking the result;
all three found the seccomp filter case the check now covers. I
reviewed the change and the test logs.
---
 arch/um/os-Linux/skas/process.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/arch/um/os-Linux/skas/process.c b/arch/um/os-Linux/skas/process.c
index bca05a5a7..b25b098f5 100644
--- a/arch/um/os-Linux/skas/process.c
+++ b/arch/um/os-Linux/skas/process.c
@@ -369,6 +369,24 @@ static int __init init_stub_exe_fd(void)
 	stub_exe_fd = memfd_create("uml-userspace",
 				   MFD_EXEC | MFD_CLOEXEC | MFD_ALLOW_SEALING);
 
+	/*
+	 * Hosts that do not know MFD_EXEC (Linux before 6.3, gVisor) reject
+	 * it with EINVAL, and their memfds are executable without it. EINVAL
+	 * can also come from a seccomp filter on a newer host, where
+	 * vm.memfd_noexec can make the retry non-executable: check for that.
+	 */
+	if (stub_exe_fd < 0 && errno == EINVAL) {
+		struct stat st;
+
+		stub_exe_fd = memfd_create("uml-userspace",
+					   MFD_CLOEXEC | MFD_ALLOW_SEALING);
+		if (stub_exe_fd >= 0 &&
+		    (fstat(stub_exe_fd, &st) < 0 || !(st.st_mode & 0100))) {
+			close(stub_exe_fd);
+			stub_exe_fd = -1;
+		}
+	}
+
 	if (stub_exe_fd < 0) {
 		printk(UM_KERN_INFO "Could not create executable memfd, using temporary file!");
 

---
base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
change-id: 20261210-uml-mfdexec-0f0faee488f1

Best regards,
--  
Carroll Guertin <cguertin@lattice-sys.com>



