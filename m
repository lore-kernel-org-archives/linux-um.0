Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21F260B7171
	for <linux-um@archiver.kernel.org>; Mon, 21 Dec 2026 17:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h8ghxBvt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KigCrf41
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VPeXD76/QdoCF9gS8cMCWw+Wo9f4irlltPqavqNAKak=; b=h8ghxBvtz26+qy
	fNtl/OkFtnoPdh65Sk6X0Z3vJO/0lrVM0+AlB3TgqkOr6qbry0Z6oCYTu8OUwdFEKqXuHLB9Jk35g
	MopBrX7TjQvGbptuivI6Ziq9ZrcGCzJ/DIHdTWAKBkxv1Yl0Cj1/sbkIHVkRTPEpKY4yIUiA11aMR
	1lqG7Vnsm8gew32MV4qNb6zq0ixFHAZT8VgFoBdzvI+xS9tnwqjynXuGgPmVz8UM+4USK6PsYOtGV
	onCxOhyZ6Gt3CAjvFL1yWHI3PVaw+8xxto8b2nltuJv8EgKxjMcRaDK8v0gtuVRqlXZx1cX9YSBo2
	mEn4bZEf10Gzpn6Tk+5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhLc-00000008lqr-0O8S;
	Mon, 21 Dec 2026 17:38:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhLa-00000008lqG-2f3n
	for linux-um@lists.infradead.org;
	Mon, 21 Dec 2026 17:38:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D103E625ED;
	Mon, 21 Dec 2026 17:38:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 931441F000D9;
	Mon, 21 Dec 2026 17:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874733;
	bh=VPeXD76/QdoCF9gS8cMCWw+Wo9f4irlltPqavqNAKak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KigCrf414gVxQXpUDoYi61LPhNCSYL+Ld6Uglfgxq8/vu8VzNAth9ZAJwU9vho2d2
	 MlwZkM56yrtei/dOMk5EaA+P2Y0zUaTZcTiC/dgMnuu1+rMnciKJjnlKV845U1jHBm
	 riib4gqufEJs03mQGEmrGuyejLnf2jXfF4Q4P1N9O7rgjNOKo1P+rcgHJK9hXiCyLD
	 JsKWuNU8oDev2Qdyft1dOOmMChHBrKtqMfBFUiemk4Psgq9Vbad2f0gYKnHKMlsjTI
	 ZKK9iccilgnz7y2uIAmvqmt4bVZM+1d/eI7T7jrimSJ7IhE+0HsLuJrQ+E8YpfaziA
	 XecXJGiH+UGjQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] um: improve checking for --no-warn-rwx-segments
Date: Mon, 21 Dec 2026 12:02:25 -0500
Message-ID: <20261221171316.1184659-830-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit 82ddd2bd76539021891d74797d6ab626f3cfe2f6 ]

Since LLVM=1 might end up using different linkers for
CC as linker and LD, use detect --no-warn-rwx-segments
support using CC.

Link: https://patch.msgid.link/20260923173523.15f90065ca57.I3079cffd8db3a639e93c3e2624c61bbebadc3cbd@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `82ddd2bd76539` to the checked-out **Linux v7.3.6** tree. UML
probes `LD` for `--no-warn-rwx-segments`, but it links `vmlinux` through
`CC`. I reproduced a final-link failure when BFD accepted the option and
Clang invoked LLD, which rejected it. The candidate fixed that failure
and applied cleanly. [UML flag selection](/home/sasha/linux-
cve/arch/um/Makefile:136) · [UML final link](/home/sasha/linux-
cve/scripts/link-vmlinux.sh:80)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `um` is the subsystem. `improve` is the action. The
stated intent is to check support for the warning option through the
compiler driver. |
| 1.2 Tags | `Signed-off-by: Johannes Berg <johannes.berg@intel.com>`
and the `Link:` below are the complete trailer list. There are no
`Fixes:`, reporter, tester, reviewer, acknowledgement, or stable
trailers. [Patch submission](https://patch.msgid.link/20260923173523.15f
90065ca57.I3079cffd8db3a639e93c3e2624c61bbebadc3cbd@changeid) |
| 1.3 Body | The author explains that `LLVM=1` can select different
linkers for `LD` and `CC`. The message gives no affected kernel version,
diagnostic, or reproduction. |
| 1.4 Hidden fix | The wording understates the impact. Selecting the
option using the wrong executable can pass an unsupported argument to
the final linker. The local test below demonstrated that failure. |

### Phase 2 — Diff and behavior

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `arch/um/Makefile`, **4 additions and 3
deletions**. Three additions are comments. The only changed logic is the
assignment to `LDFLAGS_EXECSTACK`. |
| 2.2 Before and after | Previously, `CONFIG_LD_IS_BFD=y` enabled an
`ld-option` check against `$(LD)`. The replacement uses `try-run` to
link an empty C input with `$(CC) -Wl,--no-warn-rwx-segments -shared`. A
successful link adds the option to the UML link flags. |
| 2.3 Mechanism | This is a build-tool capability detection bug. A false
positive breaks the link. A false negative leaves the BFD RWX warning
visible. Both occurred locally. |
| 2.4 Quality and risk | The probe exercises the compiler-driver
interface that consumes the option. The existing `-z noexecstack`
setting is preserved. `readelf` confirmed that suppressing the
diagnostic left the test ELF’s RWX segment permissions unchanged. [Probe
implementation](/home/sasha/linux-cve/scripts/Makefile.compiler:22) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `bd71558d585ac` introduced the BFD guard and `ld-option`
probe. Ancestry checks place it after v6.0-rc6 and in v6.0-rc7. Its
commit message records RWX warnings from both kallsyms links and
`vmlinux`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow. I
inspected the blame-identified commit directly and verified it is an
ancestor of this checkout. |
| 3.3 File history | `6aa56115c73b3` routed the flags through
`CFLAGS_vmlinux` so UML would actually use them. `83e913f52aba6`
subsequently added LTO flags. Both are ancestors of local `HEAD`. |
| 3.4 Author | Johannes Berg is a listed UML maintainer. His local UML
history also includes build work such as `6e3fc802ab86e`, which
consolidated asm-offset generation. [Maintainers](/home/sasha/linux-
cve/MAINTAINERS:28498) |
| 3.5 Prerequisites | `try-run`, `comma`, and the `CFLAGS_vmlinux` route
all exist locally. The candidate parent’s `arch/um/Makefile` is byte-
for-byte identical to this checkout’s copy. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. `-a`
found one revision, v1. The retrieved thread contained the cover letter
and three patches, with no review replies, objections, or stable
nomination. [Original submission](https://patch.msgid.link/2026092317352
3.15f90065ca57.I3079cffd8db3a639e93c3e2624c61bbebadc3cbd@changeid) |
| 4.2 Recipients | `b4 dig -w` and the message headers identify `linux-
um@lists.infradead.org` and Berg’s two addresses. The thread contains no
independent review or test endorsement. |
| 4.3 Bug report | The cover letter says Berg encountered problems while
getting UML working with Clang 23. It does not attribute a specific
build failure to patch 3. No separate report or affected-user count was
verified. [Cover letter](https://lore.kernel.org/linux-
um/20260923153523.987904-5-johannes@sipsolutions.net/) |
| 4.4 Series | This was patch 3/3. Patch 1 changes placement of large
ELF sections. Patch 2 changes stub compilation flags. Neither supplies
code used by this probe, and the candidate worked in isolation. |
| 4.5 Stable history | Date-bounded stable-list searches for the exact
subject and for UML plus the option name returned zero matches from
September 1 through November 28, 2026. |

### Phase 5 — Build-path analysis

| Step | Record: |
|---|---|
| 5.1 Changed code | The diff changes a Make assignment. The consuming
shell function is `vmlinux_link()`. |
| 5.2 Callers | `LD_FLAGS_CMDLINE` wraps the options in `-Wl,` and
`CFLAGS_vmlinux :=` captures them. `vmlinux_link()` consumes that value
for UML’s final link and any enabled intermediate links. [Flag
export](/home/sasha/linux-cve/arch/um/Makefile:141) |
| 5.3 Callees | The old `ld-option` executes `$(LD)` with the option and
`-v`. The new `try-run` executes `$(CC)` and uses its link exit status.
The UML branch of the link script invokes `${CC}`. [Old
probe](/home/sasha/linux-cve/scripts/Makefile.compiler:76) · [Link
invocation](/home/sasha/linux-cve/scripts/link-vmlinux.sh:103) |
| 5.4 Reachability | An ordinary `ARCH=um` build reaches the affected
code through `linux` → `vmlinux` → the `vmlinux.unstripped` link rule →
`link-vmlinux.sh`. The trigger is a build operation and requires no
kernel boot or runtime syscall. [UML target](/home/sasha/linux-
cve/arch/um/Makefile:100) · [Link rule](/home/sasha/linux-
cve/scripts/Makefile.vmlinux:65) |
| 5.5 Similar patterns | The top-level Makefile also probes BFD, but
adds that flag after UML has captured `CFLAGS_vmlinux`. The x86
compressed-kernel rule uses an analogous BFD probe and links through
`$(LD)` directly. [Top-level flag](/home/sasha/linux-cve/Makefile:1246)
· [Compressed-kernel rule](/home/sasha/linux-
cve/arch/x86/boot/compressed/Makefile:62) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138ed`. Lines 137–139 of its UML Makefile contain the original
probe. |
| 6.2 Backport difficulty | `git apply --check --verbose` passed against
the checkout. No adjustment is required. |
| 6.3 Equivalent fixes | The path-limited history found the earlier
flag-routing fix. Inspection and testing confirmed that the wrong-linker
probe remains active in this tree. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by the requested classification. The
changed file controls User-Mode Linux builds. A failed link prevents the
affected builder from producing the UML image. |
| 7.2 Activity | The latest 20 `arch/um` commits include active
maintenance. Blame and the Makefile history show that the specific probe
has persisted since 2022. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | UML builders whose configured `LD` and compiler-
driven linker differ in support for this option. |
| 8.2 Trigger | Selecting different linker capabilities is sufficient.
The result was deterministic in the focused tests and required no
elevated builder privilege. The frequency of these configurations in
deployed build systems is unverified. |
| 8.3 Severity | **HIGH for the affected build** when LLD rejects the
argument and the final link exits 1. **LOW** in the opposite direction,
where BFD emits a warning and exits 0. |
| 8.4 Trade-off | The benefit is a working link for the failing
configuration. Regression risk is low given the single optional flag and
the successful matched-linker controls. |

These are the observed results using the checkout’s Make logic,
Clang/LLD 21.1.8, and GNU BFD 2.47.50. Both mixed configurations were
also exercised through the actual `scripts/link-vmlinux.sh` using
fixture objects.

| Kbuild `LD` | Linker invoked by `CC` | v7.3.6 | With candidate |
|---|---|---|---|
| LLD | BFD, local Clang default | Linked with an RWX warning | Linked
quietly |
| BFD | LLD | Failed with `unknown argument '--no-warn-rwx-segments'` |
Linked quietly |
| BFD | BFD | Linked quietly | Linked quietly |
| LLD | LLD | Linked quietly | Linked quietly |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the reproduced
final-link failure, its correction with this patch alone, and the clean
applicability check. The scope of benefit is limited to affected UML
toolchains. A full UML kernel build and boot, other compiler versions,
and real-world prevalence remain unverified.

**9.2 Record:** Assessment against the [local stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The probe uses the consuming
compiler driver. Both mismatch directions and both matched controls were
tested. |
| Fixes a real user-facing bug | PASS | The local UML link script failed
before the change and succeeded afterward with the same fixture inputs.
|
| Important issue | PASS | An unsupported linker argument prevents image
generation. Build errors are explicitly covered by the stable rules. |
| Small and contained | PASS | One Makefile, +4/−3, one changed probe. |
| No new feature or API | PASS | The change selects an existing warning
option. |
| Applies to this tree | PASS | Identical preimage and successful `git
apply --check`. |

**9.3 Record:** The **build-fix** category applies.

**9.4 Record:** The demonstrated link failure and low-risk correction
justify a backport to v7.3.6.

### Verification

- **Phase 1.** Exact-subject, path-limited Git lookup and `git show`
  verified the upstream SHA, author, message, and complete trailers.
- **Phase 2.** `git show --numstat --patch` verified the hunk and
  counts. Reading `try-run` and `ld-option` established their success
  conditions. `readelf -lW` verified the BFD fixture retained its RWX
  load segment.
- **Phase 3.** Range-limited blame, path- and author-limited logs, `git
  show`, release ancestry checks, and `MAINTAINERS` verified the origin,
  flag-routing history, and author role.
- **Phase 4.** `b4 dig -c` with the default, `-a`, `-w`, and `-m` modes
  verified the match, revision, recipients, and four-message thread.
  Direct web reads failed with HTTP 403. The original thread was
  recovered through `b4`, and corrected `lei --stdin` stable-list
  queries completed successfully with zero rows.
- **Phase 5.** Source searches and reads traced the Make targets,
  variable expansion order, Kconfig linker identity, shell invocation,
  and sibling BFD probe. Clang’s `-###` output and the resolved
  `/usr/bin/ld` verified its local default linker.
- **Phase 6.** `git describe`, the top-level version fields, a parent-
  to-`HEAD` file comparison, working-tree checks, and `git apply
  --check` verified the target and clean applicability. Initial sandbox
  startup failed because `/tmp` had exhausted its inodes. The checks
  were rerun successfully.
- **Phase 7.** The 20-entry `arch/um` history, Makefile history, and UML
  maintainer entry verified subsystem scope and activity.
- **Phase 8.** Eight before-and-after fixture links produced the four
  matrix rows. Four additional runs through the checkout’s UML final-
  link script confirmed both mixed-toolchain results. The temporary
  inputs isolated flag handling from the rest of the kernel build.
- **Phase 9.** The local stable rules explicitly include build errors.
  The verdict rests on the reproduced failure, tested correction, diff
  scope, and clean application. Full-kernel build and boot coverage
  remain unverified.

**YES**

 arch/um/Makefile | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/um/Makefile b/arch/um/Makefile
index 937639edc295e..d930c5f25fb95 100644
--- a/arch/um/Makefile
+++ b/arch/um/Makefile
@@ -134,9 +134,10 @@ LINK_WRAPS = -Wl,--wrap,malloc -Wl,--wrap,free -Wl,--wrap,calloc
 # Avoid binutils 2.39+ warnings by marking the stack non-executable and
 # ignorning warnings for the kallsyms sections.
 LDFLAGS_EXECSTACK = -z noexecstack
-ifeq ($(CONFIG_LD_IS_BFD),y)
-LDFLAGS_EXECSTACK += $(call ld-option,--no-warn-rwx-segments)
-endif
+# check --no-warn-rwx-segments with CC-as-linker since that gets used
+# for vmlinux and is where we need the option, in particular with LLVM=1
+# it might be different links (ld.bfd vs. ld.lld)
+LDFLAGS_EXECSTACK += $(call try-run,$(CC) -Wl$(comma)--no-warn-rwx-segments -shared -x c /dev/null -o "$$TMP",--no-warn-rwx-segments)
 
 LD_FLAGS_CMDLINE = $(foreach opt,$(KBUILD_LDFLAGS) $(LDFLAGS_EXECSTACK),-Wl,$(opt))
 
-- 
2.53.0


