Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83103606A322
	for <linux-um@archiver.kernel.org>; Fri,  4 Dec 2026 04:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FuVFz771;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0KdBX6Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=; b=FuVFz771Uf33f5eRFcTTbiC8zW
	eouKNrnKEAkSWspCOheNsEq4LyKcZKTIROUgcI/0vORPen27B/afWB9dSBpC5Pxy+psrmGp0FLEKK
	cFRa6CVQa+iupy63v5XThTGPTqrxn6nxrnb+Iti3YKYdhwSk6vwZ6iCRvhblQAfqSk+gLg3xYDNCf
	8s1fr8qOU8XX03H1DZCVxn/9FTKzyYP72P1z4WjtuaePsJtiAk5zVyb3Aky49R8XwLcyCiUagnJaE
	t2q0s6i96jFmt2TZgJZbM4fwHJOWVmIas/FUzewdU3qvzV4J/QCZ9udxK3U5zrxop3NriDkLtG4ND
	FTb+wI/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKZd-0000000GaYp-2mLw;
	Fri, 04 Dec 2026 04:07:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKZP-0000000GaXG-0nQp
	for linux-um@lists.infradead.org;
	Fri, 04 Dec 2026 04:07:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5180260F9A;
	Fri,  4 Dec 2026 04:06:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1CFB1F00934;
	Fri,  4 Dec 2026 04:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796357210;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F0KdBX6YNU31AXbGS/4JEgGLUuWoq3+s7wPT/gUS/Ey24uGujZlFmVJfDdDv6RXM7
	 ayOFqGLvuZOTXv1v6FdAqlk8UUghvBD55MMbNSD2iNQIafodfE7HVFaOaoux0reFP4
	 u8wd4bvja/c9nGgq/+NU1XGZ57GekaRFovOMQQoQUGsNmRYCeQ4DZYRD4lQgqHcR4K
	 aKgqOayasyEyH8LEKVIEV5/wqERqWIy/V7MwNX3ryFsutPaN6BgRe6jz4e38YwepC9
	 CkQgrj1TjHJ0XmPrxqY+9FM0frmvwmTwtDX3Z51rI6Ik7Crv4LrVU2S+GLqX3IrSHV
	 0F9vfA8V2uqjQ==
From: netdev-bot+sinfo@kernel.org
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Jason Wang <jasowangio@gmail.com>, netdev@vger.kernel.org,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, "David S. Miller" <davem@davemloft.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>,
 Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Richard Weinberger <richard@nod.at>,
 Anton Ivanov <anton.ivanov@cambridgegreys.com>,
 Johannes Berg <johannes@sipsolutions.net>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Chris Arges <carges@cloudflare.com>, Paulos Yibelo <habte.yibelo@gmail.com>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>,
 virtualization@lists.linux.dev, linux-um@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC net v11 0/6] more virtio-net csum hardening
Date: Fri, 04 Dec 2026 04:06:48 +0000
Message-ID: <179635720832.3305.6368725752488427651@kernel.org>
In-Reply-To: <20261204.rfcv11.99731.0.zakinko@snowrabbit.org>
References: <20261204.rfcv11.99731.0.zakinko@snowrabbit.org>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

