Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1E4606A32F
	for <linux-um@archiver.kernel.org>; Wed,  9 Dec 2026 10:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mkkEtPgm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkblhN19
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=; b=mkkEtPgmX49jOc3b/Wexz3hJI0
	tGnHBkqNEDjn/xkIuBfjN+WHMAQUFBZ2mAGi47NzrRd+PdqTvGpyVJqe1J/VTL+c0YTkpKZzEEcQs
	AmQYXtRxMUJtyLr4mEZbbSy/hpNavENJgS0Uvp+ZgC4fwwryaxVYTqzcq3Vq1u/0aVLJGkJwmXsz/
	nRcFfty8Bh/gjcEGrTGINP7QN73Nd1ylR3tQgkFXXzEZ+njnAl5DGsTwnrRxvIS0XBLKEdmUUG1mT
	g7fCkZNk4HJoHbUEFhnRa38u/CgfxYAPErkXeHYlVf6qpramblmKiSV1i2d//MTDzVBfggMd2O3aj
	GNr444XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEpY-0000000BXxw-34wQ;
	Wed, 09 Dec 2026 10:23:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEpP-0000000BXvT-2slm
	for linux-um@lists.infradead.org;
	Wed, 09 Dec 2026 10:23:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BE15C600D8;
	Wed,  9 Dec 2026 10:23:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21E451F0092B;
	Wed,  9 Dec 2026 10:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811794;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WkblhN19wMCj3Or+6RBuiGkJsqLYY6HahLiwJ4OWVG+4/jy5TkbAeq2CMWSRXh9VT
	 Wuf0R8vXVkA6EsEq7voInt8fLL2npq78Cte556YG+BJ+h0nRRus8qk3i9XtHoH3Cu2
	 rXnAObPf+n0lESSRIcxWsOJsZjLeJgO64MhDolzKupm1yPq7LWHT6ocE/A52wtby9C
	 Itqr1G0wKMvfDKZFXBxO35Zq0OgEMvN/6ittlnIaaeucTgu+q4XNAdfhMxJO/N7yWE
	 u6REZu29cf1tEwe7CEd9XEM1jtbYP9wzhyl3KmQCZ8rtN+wHLN7OynmdC6q+Veeen2
	 f4mVoIgd/OiGg==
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
 Jiri Pirko <jiri@resnulli.us>, virtualization@lists.linux.dev,
 linux-um@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH RFC net v13 00/10] more virtio-net csum hardening
Date: Wed, 09 Dec 2026 10:23:12 +0000
Message-ID: <179681179264.3307.3490057953987648970@kernel.org>
In-Reply-To: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

