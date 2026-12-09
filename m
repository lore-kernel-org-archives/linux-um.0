Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927B2606A330
	for <linux-um@archiver.kernel.org>; Wed,  9 Dec 2026 13:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MUQ0QfHv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mTw4dU8z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QlqJLHPTHcEU8edU5oeBdORaDy+MJADkAcJfxLs1R5c=; b=MUQ0QfHvBQn/HC
	W4i0knJiq5te9bx5yLNVxQqixw1ApcsxBh3vu0O0tO1ihmZf+gP/lb5dpU5p6oXphorBdGu7Iy1Yl
	eF7RAeRhxi2c/bf3tEDRX9qMScTdUjZU570CMGcaQA3n/jenNmvJxjNmsGK75rGZu5xRPz0W93COv
	HxB99If2Ot8E2LQ89OqyQJH5vH8gNYP1sqXOSfAMVwy4plpQ55LFyNe6ScIf/m3phGvXqii8q29g8
	cYQEE9X0cx4N3CmRE6jvSiiLlFEjrcymtEErVmqfTXSaxnh7FSlo1abqGpb18tW3YVxbr5NmmEYCo
	zAYCaMiY8MhkNdDaRHog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHpe-0000000C9B9-3iAF;
	Wed, 09 Dec 2026 13:35:42 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHpd-0000000C98P-00G8
	for linux-um@bombadil.infradead.org;
	Wed, 09 Dec 2026 13:35:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=QlqJLHPTHcEU8edU5oeBdORaDy+MJADkAcJfxLs1R5c=; b=mTw4dU8zfocsy4rOssz7ylkdTK
	WruO/MfvW7U2ZRLqNhndWyMaYW92hRB+4vM1MGPPxyF46d6oI7M8SJ6lcA/36hTNYoiIDplYojiXe
	rvGd/MZCEhacrE+bbk+KNLV7P3vdAPdbcN5pTDVwYrpqQUdhvr/C82P1E+xy5XcViY40sKyK1Qr2n
	PYkvMxEQ4QDzIH8L9SK3EvRCU34VkuygHfB3PAKqPG/iPNhtwhp8kVLIYO8fPEiKwXm4p4mjhjpKC
	Pt73ZJqGkpQp3kvdP96U8cS2pZ1CxhCuXiKX52i4Pj3SfOq+Ml18DtRbPq+k8pjuP5D+kvGFCF5Jh
	QK4ZM5+w==;
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by desiato.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHpU-00000000jIf-49g2
	for linux-um@lists.infradead.org;
	Wed, 09 Dec 2026 13:35:38 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 7B33BC92FC; Wed,  9 Dec 2026 22:35:27 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Michael S. Tsirkin <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	David S. Miller <davem@davemloft.net>,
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
	Jiri Pirko <jiri@resnulli.us>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v13 00/10] more virtio-net csum hardening
Date: Wed, 09 Dec 2026 22:34:16 +0900
Message-ID: <20261209.rfcv13-reply-bot.zakinko@snowrabbit.org>
In-Reply-To: <179681179264.3307.3490057953987648970@kernel.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
	<179681179264.3307.3490057953987648970@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_133533_791015_4909A804 
X-CRM114-Status: UNSURE (   8.45  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is not theoretical. The underlying issue was reported by Paulos
Yibelo, with more variants from the people credited in patch 4.
Injecting, through a tap with a virtio_net_hdr, a frame whose csum_start
and csum_offset point away from the transport checksum, a kprobe on
__dev_queue_xmit() showed the skb still CHECKSUM_PARTIAL with csum_start
inside the payload. With the series the checksum is completed at
ingress, or the frame is dropped when it is GSO.

For what changed in v13, in an arm64 VM:

- With v12, root in a user namespace could pass a writable fd of the
  sysctl to root in the initial user namespace, and the write turned
  validation off for that network namespace; with v13 the open fails.
- v12 accepted a UDP tunnel GSO packet with NSH in front of the outer IP
  header and an IPv6 packet with two Routing headers that both have
  segments left; with v13 the write fails with EINVAL.
- Plain IPIP, GRE, VXLAN and GENEVE packets from a guest without tunnel
  offload kept CHECKSUM_PARTIAL on the base kernel and were completed by
  v12; with v13 they are kept again.

The double free in vector_legacy_rx(), bond or team over an IFF_TUN
device, ppp and teql with SOCK_RAW, and the team type change race were
found by reading the code; I did not trigger them. For the race I
changed the type of a team 100 times while sending through it and saw
nothing.

Showta

