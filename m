Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF13606A332
	for <linux-um@archiver.kernel.org>; Sat,  5 Dec 2026 12:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BbRvBB3R;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=KSC1wuCD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O4LwAlQyYabnESngVz/Xw0EXO0dXL8tW2FeKsVAR0oM=; b=BbRvBB3R3/rO6tuqDozvzfOnCW
	gpQrIFdzOgTylhyGl0Yt7GHFXivfLrCwZn73w5xEI+QchWYniIiB+2VFvbjw+aOO1wz1zVkYLVper
	fIRCunpOT/h3YS/Adiv5bFVzyZruwamM2NSAyBI0ZSH3BMSV4S4gS/P1zgGYSEbN1YCoXbWzE1Hlw
	rdS6iuxgE2syyuNz9defUtFhCvXbsK0/4kuu2MuLQvbjJOf7BDSHkxZWGtlpyNyNjXf+xRcKCQHo7
	M4kZnznGmUqfzLD6yq3aChXEEl47iOVsCAB28KfZiHBduzC+vgUm7/ohNNUVhmz15kYhVXh7binMS
	5Zs2lJIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoVc-00000002NoK-0Ar6;
	Sat, 05 Dec 2026 12:04:56 +0000
Received: from todd.t-8ch.de ([2a01:4f8:c010:41de::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoVY-00000002Nnt-0nLh
	for linux-um@lists.infradead.org;
	Sat, 05 Dec 2026 12:04:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796472285;
	bh=OjWr/8Wv0NwbbUp+N+T7Usd1fTgmm6ngStyIs3JHEDg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=KSC1wuCDdL6WSjsMxsSNKVc/H+Yppr1fXq2Ik7vsRupQu6+cxnBPDrBvDa2+UMNo8
	 wS0wtdkkMFXHmmgHIfbhsfcg2dW8utzDVgCiKiWLJWJv4opW3DJmU4fePwVKsWcLiA
	 HIg6QPVVORrnCottdP75kje8tPIm6ZobIJLaQuGI=
Date: Sat, 5 Dec 2026 13:04:45 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: HONG Yifan <elsk@google.com>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, Masahiro Yamada <masahiroy@kernel.org>, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, linux-kbuild@vger.kernel.org, linux-um@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] kbuild: avoid recursive make headers when HEADER_ARCH is
 set
Message-ID: <6e624021-d4ee-4a17-aa53-2d068e08697f@message-id.t-8ch.de>
References: <20261204232102.1380500-1-elsk@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204232102.1380500-1-elsk@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_040452_529798_968754CE 
X-CRM114-Status: UNSURE (   7.78  )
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-04 23:21:02+0000, HONG Yifan wrote:
> When HEADER_ARCH is set (ARCH=um), the headers target spawns a recursive
> $(MAKE) -f $(srctree)/Makefile HEADER_ARCH= SRCARCH=$(HEADER_ARCH) headers.
> This re-runs $(version_h), scripts_unifdef, uapi-asm-generic, and
> archheaders a second time.

(...)

> Fixes: 268d191abc57 ("kbuild: implement CONFIG_HEADERS_INSTALL for Usermode Linux")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/r/CAABy=s2iGODbNUdjYFd3MHLsTWsoN3_L5=v4aTX_wW4C3n1_Rg@mail.gmail.com
> Signed-off-by: HONG Yifan <elsk@google.com>

Reviewed-by: Thomas Weißschuh <linux@weissschuh.net>

> ---
>  Makefile | 8 ++------
>  1 file changed, 2 insertions(+), 6 deletions(-)

(...)

