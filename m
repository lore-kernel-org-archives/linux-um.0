Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2558C606A335
	for <linux-um@archiver.kernel.org>; Mon,  7 Dec 2026 13:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ujGBs7Pf;
	dkim=pass (2048-bit key) header.d=fritz.com header.i=@fritz.com header.a=rsa-sha256 header.s=mail header.b=ilDPiTk3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I7HF0GEnr5CgLs4qyzhj3kmzxvNbAkdlwELwc/ZyrWA=; b=ujGBs7Pfyf9wMZL2UK2izQqNMR
	XovZDs+utakZLVEj3usC6B0wojJ2y19rIvj7cSX7PT0b14shhrSLxmb+bSsNyEycTGsxwsPEBC3t8
	StV+wFJeev6bLYawhb1WzXIeAeP51NWI4SsuSSXkECyI/zZjRT8g/RRNWDggvNNlvDcltTUEBpedy
	/YErvpWKCtFJg6jjarP0ktKMqpZ32UMZjZMqn1D9IixLqDEFWhiKKsnS5JcaG3km9RnhD1MxMO5Bk
	Y9GDNOMM2m/V7vOoh/xNdhAzFC83+BJ7L1p/cahV9YSmXZUjk//WmVIdveCXgOPKZGPCn8vTCCay9
	bI95mEMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYev-00000005mor-2ED2;
	Mon, 07 Dec 2026 13:21:37 +0000
Received: from mail.avm.de ([2001:bf0:244:244::119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYer-00000005mnK-3Yop
	for linux-um@lists.infradead.org;
	Mon, 07 Dec 2026 13:21:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fritz.com; s=mail;
	t=1796649687; bh=nQMDah5T0LU3DfuHkkJeYlQ/pOXC4ahw3KNXP7vglts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ilDPiTk3a2GpigVVovQsZNNegBXgIixzgtmJiJAzRTtWubeQBNoripzw7ovqNZmzQ
	 aMU8/0iVPgZ07+OM3D0eroYI12lO9jLXGF8gGh7zny26G3OPwtdB2crMIFRNXlTrp7
	 98/ET36nVU1EaSfAsI/gr5lT8Jw0kcPMOVnIdX/+ovSUY8bp1yLZiE9mS7N9+I1hrD
	 6NKCUqtwpOALmLK3UP9/mpsPRTDE7FrhPev89h4WVpbS8cZtfeCo+5B/6hxb4rLI6C
	 tMELk7ktPyVqPFFOsWzhgj9arBcngLeDJX2AX3KR7yq657Z6Jt9bldBm+UM9XLpJW2
	 DWf1moMRDfTHw==
Received: from [2001:bf0:244:244::78] (helo=mail.avm.de)
	by mail.avm.de with ESMTP (eXpurgate 4.57.1)
	(envelope-from <n.schier@fritz.com>)
	id 6b16b2d7-9684-7f0000032729-7f000001c9c6-1
	for <multiple-recipients>; Mon, 07 Dec 2026 14:21:27 +0100
Received: from mail-auth.fritz.com (unknown [IPv6:2001:bf0:244:244::78])
	by mail.avm.de (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 14:21:27 +0100 (CET)
Date: Mon, 7 Dec 2026 14:21:26 +0100
From: Nicolas Schier <n.schier@fritz.com>
To: HONG Yifan <elsk@google.com>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
	Masahiro Yamada <masahiroy@kernel.org>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	linux-kbuild@vger.kernel.org, linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] kbuild: avoid recursive make headers when HEADER_ARCH is
 set
Message-ID: <20261207-sophisticated-fine-starling-1818ae@l-nschier-aarch64>
References: <20261204232102.1380500-1-elsk@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204232102.1380500-1-elsk@google.com>
Organization: FRITZ! Technology GmbH
x-ms-reactions: disallow
X-purgate-ID: 149429::1796649687-DBDB4B72-06A7E1B2/0/0
X-purgate-type: clean
X-purgate-size: 1714
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-pfmilter: host: postfix-mx-02  mail-id: 85772A0536  external: no
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_052134_532219_6A6BE1D6 
X-CRM114-Status: GOOD (  13.64  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 11:21:02PM +0000, HONG Yifan wrote:
> When HEADER_ARCH is set (ARCH=um), the headers target spawns a recursive
> $(MAKE) -f $(srctree)/Makefile HEADER_ARCH= SRCARCH=$(HEADER_ARCH) headers.
> This re-runs $(version_h), scripts_unifdef, uapi-asm-generic, and
> archheaders a second time.
> 
> Because headers is in no-dot-config-targets, the recursive sub-make skips
> include/config/auto.conf and drops CONFIG_WERROR flags (-Werror and
> -Wl,--fatal-warnings) from KBUILD_HOSTCFLAGS and KBUILD_HOSTLDFLAGS,
> causing scripts/unifdef to be recompiled on every prepare build with
> CONFIG_HEADERS_INSTALL=y and CONFIG_WERROR=y. During parallel builds, the
> recursive $(build)=scripts scripts/unifdef also races with the scripts
> target even when scripts depends on the outer scripts_unifdef.
> 
> arch/um/Makefile's archheaders target already invokes
> ARCH=$(HEADER_ARCH) asm-generic archheaders, generating the required
> arch/$(HEADER_ARCH)/include/generated/uapi/ headers. Invoke $(hdr-inst)
> directly for include/uapi (passing SRCARCH for include/uapi/Kbuild) and
> arch/$(or $(HEADER_ARCH),$(SRCARCH))/include/uapi instead of recursing
> into top-level headers.
> 
> Investigation, verification, and patch drafting were assisted by Gemini.
> 
> Fixes: 268d191abc57 ("kbuild: implement CONFIG_HEADERS_INSTALL for Usermode Linux")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/r/CAABy=s2iGODbNUdjYFd3MHLsTWsoN3_L5=v4aTX_wW4C3n1_Rg@mail.gmail.com
> Signed-off-by: HONG Yifan <elsk@google.com>
> ---
>  Makefile | 8 ++------
>  1 file changed, 2 insertions(+), 6 deletions(-)
> 

Thanks!

Reviewed-by: Nicolas Schier <n.schier@fritz.com>

