Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FD5606A32F
	for <linux-um@archiver.kernel.org>; Mon,  7 Dec 2026 16:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mNzRDNoR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+RrHxYq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GuFADAX54CiKM6Wx2nDVZIMr5CavPX+EVGnTAkiAwm0=; b=mNzRDNoR1bvvd2
	Z3mhEOE6HC00zFHs358tsiqLdqkLL7sEA7NRphUiF7M8aArpt/2mqTQZOGQXVPMfeHUr53DxTqSj3
	Gl0Qi7zxojJv9JkKaS82mU8HfrtJ8bC7/7AdoCO7FqwMLXWuDg2lLjR1u1bSMALhnnJ23vDK7RiXk
	je1qWSVWPFxx3sN6nc6Kn/zqYAEBFNXOQwawlu3uZKi0abOoyUHNL+slba4sWmFh6aqz3dc57Q64z
	cW9xw3WLdICFUaz0xIs3/U3Ff5+gl2+odHkprfdKsw5ke+S+fLCg+wLNJ7N2nv2UzDWECWmTGp6sR
	EDKLcVqZ+8YJ5TaiUMKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabug-00000006X3j-2C56;
	Mon, 07 Dec 2026 16:50:06 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabue-00000006X3J-3MlK
	for linux-um@lists.infradead.org;
	Mon, 07 Dec 2026 16:50:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 0E7926232E;
	Mon,  7 Dec 2026 16:50:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 45FEC1F0093B;
	Mon,  7 Dec 2026 16:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662203;
	bh=GuFADAX54CiKM6Wx2nDVZIMr5CavPX+EVGnTAkiAwm0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=C+RrHxYqiHoh8NEWBQ3WFnYmLHnR13wohQ+RlP0LMNygGGvXlWnusKpUwE0fjZNl2
	 TlNW1HieRGm+EsgRTgd1rRIcXA4+nrNFSiCEbMUkTqZOvGi2fT+CPS16RBRmA3gtFi
	 AhC8fEFDKW1/ShSoZeQuceFhvSsTTGf5OItOBfT5KRldnzQfMpDOzLYlSbctd0HeRw
	 xncWAGkz3dRsQgHmH4SvuXgxa/kYr3V4/9NjuxqMtZP5qMBCqfRaxwY3AcaJ1e7jlI
	 6vQyX7j0eKQvnT3dOFWqVj5Z/+IKjKpfqCMumf4sfFq//wIk1Rrz0M/IPMedRjafOu
	 etUYZksYNsxPQ==
From: Nicolas Schier <nsc@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>, HONG Yifan <elsk@google.com>
Cc: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
 Masahiro Yamada <masahiroy@kernel.org>, Richard Weinberger <richard@nod.at>, 
 Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
 Johannes Berg <johannes@sipsolutions.net>, linux-kbuild@vger.kernel.org, 
 linux-um@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261204232102.1380500-1-elsk@google.com>
References: <20261204232102.1380500-1-elsk@google.com>
Subject: Re: [PATCH] kbuild: avoid recursive make headers when HEADER_ARCH
 is set
Message-Id: <179666028251.634644.11000162281106441279.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:18:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-96b3f
X-Developer-Signature: v=1; a=openpgp-sha256; l=736; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=55VE46ndIiNHYhjsUznvKi7Tn79UOrtkJ9kuKJxB6rY=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrFtw9H1CoHIGZQuRSkaF5HuQATAxJQy6N9wFIE
 DrlHPPjfpiJAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCaxbcPQAKCRAHUgpwFiYS
 aco2EACeqY7S0jqbkCFm8bkNw6C4egWheS1GHY+0aVPtzY8uF9RrDtU+1d5qaXi/iBLJnXTfdrC
 vBmBdX15kJx/E+Ekj5qgd0La6kT/8VQfuxwJmASniu80MRb+v73CVE6I6BBIQX7TiPjHkrGL+S8
 U/5Co4XAsSoMLBCwF10zMCdLgWPzeL+Qg1t9XW5rdIMHqlJxAM2TbqXJgXbsx9zh5g5PTLB06cH
 NY13d8qKy69Wt4MUxJ0FY4V0nVLoC1TB/4kvFFMU9jF3dvYjzfdGgUj3Bmzs6Ik9cZHuaL9RiWP
 N6PikvlFGKePGSCT43GpVqrj/42LRG3SU3LpbZd6EaS2Fb5Sed9i/MxepWQ9IvdJ4eI+HEkm4jQ
 z2Yie7Yk0bp3s2V4liZmE1BbtDxR0KtxCFmDsOt3DAJu1E7NBdYfLomWtoepJjJgrfRLGZk739n
 s6btiTUMwU2ywNL1Lm+9YNA9HI8Igf0y3CxrU3w0NcNqYYJazjD1Ef4/QF/sxdH2jE9PuP1DosX
 xIdln99NrYtSEEp+82Tvyzm8B8Ha2fyBhD210rjp7+NLsQ/kQWonwzUoQk3yG7zO1/vMuIYzkeG
 428EJVie2k7fLoCRuMkurLjANXAh67pMADmHv5DdRNFNY5cKXYx4YtG6wnC3ia9nJ29MzMwxDW3
 HSBvWU3yS3clDsQ==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 23:21:02 +0000, HONG Yifan wrote:
> kbuild: avoid recursive make headers when HEADER_ARCH is set

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/1] kbuild: avoid recursive make headers when HEADER_ARCH is set
      https://git.kernel.org/kbuild/c/5c07d041

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped,
reverted or modified (e.g. trailers).

Patches applied to the kbuild-next-unstable branch are accepted pending
wider testing in linux-next and any post-commit review; they will
generally be moved to the kbuild-next branch in about a week if no
issues are found.

Best regards,
-- 
Nicolas



