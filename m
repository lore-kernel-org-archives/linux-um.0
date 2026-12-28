Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F59606A684
	for <linux-um@archiver.kernel.org>; Mon, 28 Dec 2026 14:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nzPg1L2E;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zXdQBgi0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=h0Y+zaR1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VrhJaYvkI9OYHrywW41y+cZBH8RC0eNO92ZnGZxL7ag=; b=nzPg1L2EjGoZoKY9X6kf7uU4LX
	7C4E5DQhsUMcqsz/9AdDGrebpvvrfhlrXOMGOqFaliHHEMVG06XT4pM5EO2YlB93kPoSy/hPjspUm
	/14LkMEnxkkm2mjC8Vl/inSchPy2NQXthM6y7uG/fWp9jWmoAEW/Z8zgmzoho6L2CMFKHLprTLbKR
	MPuarxJ5bptyWY2aUqfSVUAwDFem5Nx1QLTxVtKYRgi04UH+b5uiH98Y1jwC1OBTloHQGH+sbo1A+
	CzZ2xn6Z9XI/rmQK/PKFO4VdBbrKTPUtY73/VtBW764FIZJi9n10K5sivdr2fbtAThuNiNM4gaDKw
	YOBrTMcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBrk-00000002Sts-0gHH;
	Mon, 28 Dec 2026 14:38:24 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBrh-00000002StJ-3lvJ
	for linux-um@lists.infradead.org;
	Mon, 28 Dec 2026 14:38:23 +0000
Date: Mon, 28 Dec 2026 15:38:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798468699;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VrhJaYvkI9OYHrywW41y+cZBH8RC0eNO92ZnGZxL7ag=;
	b=zXdQBgi0zqXagy5QVplhZFr7KEzsITQM6a5QZ7EMY7M6nwV381MPlWaT+CxLSFuHjgwUBt
	Pq+A3PMy5jyFJriqfo+7crr+JmI+22xQuZrHPG5aVion7bH1f0G6dB05gtJZ6mgFi2IbDB
	jzQMQxDiLNacB7xKvSMEp5eqQieHdINGSqvyH7CKPtAyz6HrqLAsTKzWS3H5pGZDe9U9WF
	FOr4m0iIQ2nCjg2woLcNIVROjOuvmQv9HwSzMWpKrusbys7CwD2+AgTyTiPt8uQDswJqI9
	B3jbRuIV1Y6KYxjrLaNRZRY6xPyppP5GXIwAIZ40d5HYV1mrrwvH1fj0zGPPmw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798468699;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VrhJaYvkI9OYHrywW41y+cZBH8RC0eNO92ZnGZxL7ag=;
	b=h0Y+zaR1gCLjuf25j4prQ9U/9aU9L0Uj0W9LaiCwRDJY3Bj++0f9Qj3lBbD/wQLxRhc/DD
	D6kGKPTdXtv1XwCg==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-um@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] um: link .lbss/.ldata/.lrodata correctly
Message-ID: <20261228153328-2eb05c6b-b068-43e3-8c55-f74483991b92@linutronix.de>
References: <20260923153523.987904-5-johannes@sipsolutions.net>
 <20260923173523.3675aee4f2fc.Id8b553b971d1428abb1bd1222016758314af3098@changeid>
 <20261228145931-eba2f149-a7c3-4e07-8062-11a0e70d6619@linutronix.de>
 <b04f9faeca31934955fef2f8fb2dc6260dc29aa7.camel@sipsolutions.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b04f9faeca31934955fef2f8fb2dc6260dc29aa7.camel@sipsolutions.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_063822_075466_9E39AC8D 
X-CRM114-Status: GOOD (  14.63  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 03:25:53PM +0100, Johannes Berg wrote:
> On Mon, 2026-12-28 at 15:05 +0100, Thomas Weißschuh wrote:
> > 
> > > +++ b/arch/um/include/asm/common.lds.S
> > > @@ -11,6 +11,8 @@
> > >  
> > >    RO_DATA(4096)
> > >  
> > > +  .lrodata : { *(.lrodata .lrodata.[0-9a-zA-Z_]* .lrodata..L*) }
> > 
> > For me this bit has the reverse effect of what the commit message promises.
> > String constants end up in this section, not in RO_DATA() above anymore.
> > So they are outside of __start_rodata/__end_rodata.
> > Which leads to: is_kernel_rodata((unsigned long)"foo") -> false,
> > breaks things like kfree_const().
> 
> Strange. So before it wasn't even considered _kernel_ for me, maybe it's
> just two separate issues?

It might also have been a clang bug originally, which has since been fixed.

> IOW, would you have noticed at all if it was not considered kernel? But given
> that it's is_kernel_rodata() it seems you should have noticed?

I think the problem described in the commit message would also have triggered
the issue I am running into now. (The static "none" fallback name from
alloc_vfsmount() is actually freed). When I drop the explicit .lrodata handling
from common.lds.S, everything works fine.


Thomas

