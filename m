Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB02606A322
	for <linux-um@archiver.kernel.org>; Wed,  2 Dec 2026 20:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PW5nIllx;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Gzzed2HF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mDVBzrKCFQa4ki77PkhzOL11+WoSKVLwu8J1fKD96LE=; b=PW5nIllxg02V+DfgWYEtEcwtSp
	VvytGAe2fTgh+87ugMJFx5GVaK1jGUtIgmbZIm4Lv7wu1vopwV5xXAevqQLlME4e7eAyX0D29wbnQ
	mF+T+LO6pUAH4YXaPjS/e9VuuuflOuZ0s4/6NZXeAASHyOin7ef4+Z05Tczlez0vErO0Uf20Ysp8x
	BSoJ3inmI7gs52TyWus9jViDDJBmUi67qiNUSc185xKVrJNtnLc+lIMUk7tXJvssaV0sYU6+73ckh
	sbQecsLcWo0XcuB5qNpSWLZ6+h9NSp0TlE57nKrTtjSWFS64zZsCVLTKM3WYTh53Dxo4uv+lZjv36
	qLpFA29w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqaZ-0000000CgkA-2Hda;
	Wed, 02 Dec 2026 20:06:03 +0000
Received: from s3.sipsolutions.net ([2a01:4f8:242:246e::2] helo=sipsolutions.net)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqaV-0000000CgjU-4Bef
	for linux-um@lists.infradead.org;
	Wed, 02 Dec 2026 20:06:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Content-Type:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	Resent-Message-ID:In-Reply-To:References;
	bh=mDVBzrKCFQa4ki77PkhzOL11+WoSKVLwu8J1fKD96LE=; t=1796241959; x=1797451559; 
	b=Gzzed2HFRp3rvlECiioNHpOkaTEOs21O4hGS69frG5sFs8cV37zhLBvFrLnmkYVhIC+jZ81SSH+
	/JyBo17PbzDjLq5gW1odIA/uOji7aUVZvATruQo2V3MXAG3iLSFzvR98XoiOQTZxfnSfXvgUfNLAh
	NLCS79SQAkzbATALBt+Eob6MuoUPYJBjimwgXtGN4y5lA7YYXQbH9YPwvtbezF8zHrh62LS2kn+j3
	cszTXWaEg3UzJdysI9X8myAZ3z4KYL/oal/M0ywJD7cJlMOs8bbWgB+4u5Wn+hZaSVt1jCOrVLozk
	ubL29mhjR7Dnb79+wATdR8r9Thrsw3qgl8Zw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xYqaP-0000000Emdi-2PJM;
	Wed, 02 Dec 2026 21:05:54 +0100
From: Johannes Berg <johannes@sipsolutions.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	linux-um@lists.infradead.org,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>
Subject: [GIT PULL] uml-fixes-7.4-rc6
Date: Wed,  2 Dec 2026 12:04:01 -0800
Message-ID: <20261202200544.152873-3-johannes@sipsolutions.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_120600_205886_3370D343 
X-CRM114-Status: UNSURE (   9.19  )
X-CRM114-Notice: Please train this message.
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
Sender: "linux-um" <linux-um-bounces@lists.infradead.org>
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

Just a couple of fixes for UML that I'd been dragging my
heels on with everything else that's going on.

Please pull and let us know if there's any problem.

Thanks,
johannes



The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/uml/linux.git tags/uml-fixes-7.4-rc6

for you to fetch changes up to 5223181839096ad60d55b98d98497e939247bd0c:

  um: time-travel: don't use uninitialized fds from START ACK (2026-12-02 11:54:41 -0800)

----------------------------------------------------------------
A couple of fixes:

 - vector network driver (NAPI, hardening)

 - rust module loading

 - FD initialization in time-travel messages

----------------------------------------------------------------
Anton Ivanov (1):
      um: vector: Possible underflow and races fixes

Brad Fitzpatrick (1):
      um: time-travel: don't use uninitialized fds from START ACK

FUJITA Tomonori (1):
      rust: arch/um: Fix loading Rust modules

Suyuan Wang (1):
      um: vector: Don't clean up NAPI that was never set up

 arch/um/Makefile                    |  2 --
 arch/um/drivers/vector_kern.c       | 56 ++++++++++++++++++++++++-------------
 arch/um/drivers/vector_kern.h       |  3 +-
 arch/um/drivers/vector_transports.c |  3 --
 arch/um/kernel/time.c               | 16 ++++++++---
 5 files changed, 49 insertions(+), 31 deletions(-)

