Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4F5606A334
	for <linux-um@archiver.kernel.org>; Thu,  3 Dec 2026 02:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JwWEKkX5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:References:
	In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rSPMpyEjF9Owrag1cNVQpqHPluJlUpY2fyiXMmR4X5U=; b=JwWEKkX55M81sb8CIZY8eT9+lE
	0MKQMNXZlFFXEJC2U8lyTEeWgYW7Fcn85HGloeyVbnsqcqer1FduZ0HNzGIDsFQUe6m7hGkUOYf89
	lWxHJR3m3EwQVE8Ht5/QawK1YSaKP4UwDUlaKzN9NysuSFx/HhsVq/ewFMfq7HXebuDGl7HPdeqgs
	U5bqWvvDR7bm93Fe7PxeoRqYh25v/6cRN/yA8ryK5oQ1a5LwWwvhCVR07gCB4MC4WcP2cWwnSlBC+
	IT7S9Dmkhl8WfyoTPCkAR4I75eG35wf1ynF44l6L0G+0ygN30eT6dZlFPyPDh9R1A4yESJni3w4em
	IRwct84w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwjs-0000000DGOh-3RbS;
	Thu, 03 Dec 2026 02:40:04 +0000
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwjq-0000000DGNz-1LzQ
	for linux-um@lists.infradead.org;
	Thu, 03 Dec 2026 02:40:03 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A6F9FC92FC; Thu,  3 Dec 2026 11:39:59 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: netdev-bot+sinfo@kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Eugenio Pérez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	Björn Töpel <bjorn@kernel.org>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v10 0/6] more virtio-net csum hardening
In-Reply-To: <179626315509.3305.6607913790638974560@kernel.org>
References: <20261203.rfcv10.52108.0.zakinko@snowrabbit.org>
	<179626315509.3305.6607913790638974560@kernel.org>
Message-ID: <20261203.rfcv10-reply-bot.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Date: Thu,  3 Dec 2026 11:39:59 +0900 (JST)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_184002_612251_79E07005 
X-CRM114-Status: UNSURE (   6.89  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks. This is Michael's series; I'm carrying it, and the issue it
hardens is not theoretical and was not found by an LLM -- it was first
reported by Paulos Yibelo, with further variants from the people
credited in patch 4.

I triggered it at runtime. Injecting, through a tap with a
virtio_net_hdr, a frame whose csum_start/csum_offset point away from the
real transport checksum, a kprobe on __dev_queue_xmit showed the skb
reaching transmit still CHECKSUM_PARTIAL with csum_start inside the
payload; the stack then completes the checksum at that offset, past the
protocol processing that already read those bytes. With the series the
metadata is validated at ingress and such a frame is resolved or
dropped.

For patch 5, Chris Arges triggered a wrong outer UDP checksum with
non-zero Ethernet padding and I reproduced it for a v4 and a v6 outer;
the v10 I posted folds in his fix.

I can put these symptoms in the cover letter or the commit messages on
the next repost if that would help.

Showta

