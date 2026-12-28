Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF758606A31F
	for <linux-um@archiver.kernel.org>; Mon, 28 Dec 2026 14:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vhyO5yx0;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rZPgeBYu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=A9kIJDhd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3v8yPlxopawqjlUXUUM60fB/g+MAEwYXj/KmMNR7JmA=; b=vhyO5yx0eIgx8BzrweX5UCivcy
	q0NW5PrQd4vPXSlOsokXnVM2tC+dKuN/wI0KgyIGiqA8vQKYEEtf6iLDWNfp3vSgSmZlv8RDgPpL8
	zyt0naqBv6nrcxrqitDgw39X1TXd4zxEDee6J2osE4sLDtPfuGPKc3g1YfXRBnQQGL42K2rwDRMHV
	rOyb2s0KS0XONN5TPBx5v7TDVvhpAzkC4CIAuhawjKQLjTaLNU8Kv5IwUgp4kDGmAIXKAXDuVKWUn
	F95xVSHKINqtLi7SM1yJ5qlUStMp0ZE+ZA9gIGufC7tPs0VFG9ZD7DpF9osPl5ht7wBoKB49MCCZe
	3P8NMHpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBMM-00000002Q6o-1Jxt;
	Mon, 28 Dec 2026 14:05:58 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBMJ-00000002Q6P-27Py
	for linux-um@lists.infradead.org;
	Mon, 28 Dec 2026 14:05:56 +0000
Date: Mon, 28 Dec 2026 15:05:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798466750;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3v8yPlxopawqjlUXUUM60fB/g+MAEwYXj/KmMNR7JmA=;
	b=rZPgeBYuwL8LAP7MaDbbDYATaEiqPr4H7mgQ8M25hzHESDjkiiSslTCX+UghNHWXrboCog
	Bgp5z8QPXqW7niaY24EH0IeW3TQBRXTy9KlcTPr5kWrg+c2vjbWmY70L6gFDFmiqnPZO5Y
	QZ4Bz6bSmmMy6hlrrr6jvA/aKpTUIjBK64jENKJJ5/cLerTLJuLUw8Lev98BOeI3iVuo9J
	jFmP3dy1UJfaRmDKr6JX+FqtX8CTW//RC/kWy0T9P4Z2QzgGRkxayZP64YTjgS4bDDtVtf
	oyTczLw0cnXE0bjmrnT/q3jmbGREK265TOOSQZNN6DL2ngHbdUbbnqTNwR5LSA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798466750;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3v8yPlxopawqjlUXUUM60fB/g+MAEwYXj/KmMNR7JmA=;
	b=A9kIJDhdjlx5sJ8O1XxsohpWEF/fnD3L7obOrj074fKP4S+ksT22peciIkLU3IyoB4lys+
	F28kpQXl03ppZdAw==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-um@lists.infradead.org, Johannes Berg <johannes.berg@intel.com>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] um: link .lbss/.ldata/.lrodata correctly
Message-ID: <20261228145931-eba2f149-a7c3-4e07-8062-11a0e70d6619@linutronix.de>
References: <20260923153523.987904-5-johannes@sipsolutions.net>
 <20260923173523.3675aee4f2fc.Id8b553b971d1428abb1bd1222016758314af3098@changeid>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260923173523.3675aee4f2fc.Id8b553b971d1428abb1bd1222016758314af3098@changeid>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_060555_711906_B32CBD23 
X-CRM114-Status: GOOD (  12.84  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Johannes,

On Wed, Sep 23, 2026 at 05:34:30PM +0200, Johannes Berg wrote:
> clang 23 for me seems to put a bunch of data into these
> "large" sections, causing said data to not be considered
> kernel data by the kernel, in turn causing all kinds of
> strange bugs. Link the data from these sections in the
> right place rather than leaving them separate.
> 
> Signed-off-by: Johannes Berg <johannes.berg@intel.com>
> ---
>  arch/um/include/asm/common.lds.S | 2 ++
>  arch/um/kernel/dyn.lds.S         | 2 ++
>  arch/um/kernel/uml.lds.S         | 2 ++
>  3 files changed, 6 insertions(+)
> 
> diff --git a/arch/um/include/asm/common.lds.S b/arch/um/include/asm/common.lds.S
> index fd481ac371de..6585cb93e6eb 100644
> --- a/arch/um/include/asm/common.lds.S
> +++ b/arch/um/include/asm/common.lds.S
> @@ -11,6 +11,8 @@
>  
>    RO_DATA(4096)
>  
> +  .lrodata : { *(.lrodata .lrodata.[0-9a-zA-Z_]* .lrodata..L*) }

For me this bit has the reverse effect of what the commit message promises.
String constants end up in this section, not in RO_DATA() above anymore.
So they are outside of __start_rodata/__end_rodata.
Which leads to: is_kernel_rodata((unsigned long)"foo") -> false,
breaks things like kfree_const().

(Using clang 23.1.7 here)

> +
>    .unprotected : { *(.unprotected) }
>    . = ALIGN(4096);
>    PROVIDE (_unprotected_end = .);

(...)


Thomas

