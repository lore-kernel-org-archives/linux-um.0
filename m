Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC38F606A31D
	for <linux-um@archiver.kernel.org>; Wed,  9 Dec 2026 10:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I5S12no8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UhVQd4802s0PggaJf0WPdsE2OlWUcGcRuKRhJki0Cr4=; b=I5S12no8fX+c3w
	/yFpppa8E6Yv9ljaQEExYioc7AxlpCGn9tl6GPY1t9GpHuP5u8CbBgCeDZbhEOczNNd1pmqNVfrrd
	0BvcZT6uHyereFOGRHR0rtRRToATYXJJWqAc7Kiolmt1WzWFtrFjkbeNZjgLF0bxWRb5V5OPk8y2A
	Uzv5Na81PpT8xdFfrTtBdh8ZN7gA00VmzSM63Qflhnm7Z11pZPodxz64BgVpka/vgyIPbNE+rxzSc
	aKo1uJ5s50L9SC43Jjhi2/7BHpWL85y0D1YIzPoaiqj+t2qpNyPxtZ/3scS/mt7GOxooSfv9cpYRq
	Qnm4EXmVvHCrcAytQzmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEcP-0000000BVzH-0O1i;
	Wed, 09 Dec 2026 10:09:49 +0000
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEby-0000000BVmu-28Iw
	for linux-um@lists.infradead.org;
	Wed, 09 Dec 2026 10:09:47 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id B84BBC92FE; Wed,  9 Dec 2026 19:09:18 +0900 (JST)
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
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH RFC net v12 0/7] more virtio-net csum hardening
Date: Wed, 09 Dec 2026 19:09:05 +0900
Message-ID: <20261209.rfcv12-plain-encap.zakinko@snowrabbit.org>
In-Reply-To: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_020926_816115_356BBB83 
X-CRM114-Status: UNSURE (   7.46  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While testing v12 I found a case it gets wrong, so I wanted to report it
before anyone runs into it.

A guest whose virtio_net has NETIF_F_HW_CSUM but no UDP tunnel offload
sends IPIP, GRE, VXLAN and GENEVE packets with the inner TCP or UDP
checksum left partial: no tunnel GSO type, and csum_start at the inner
transport header. virtio_net_csum_partial_ok() only compares csum_start
with the outer transport header, so these well-formed packets are taken
as a mismatch and their checksum is completed at ingress. Nothing is
corrupted, but an overlay network inside such a guest then pays a
software checksum for every packet. I checked this on an arm64 VM with a
tap and a bridge: the base kernel keeps them CHECKSUM_PARTIAL, while v12
completes all of them.

I have a patch for v13. For packets that are not GSO, when the outer
header does not match, it looks one encapsulation deep: IPIP,
IPv6-in-IP, GRE (parsed the way gre_parse_header() does), and VXLAN and
GENEVE on their IANA ports. The inner header is worked out from the
headers in the packet, so csum_start is still matched against a header
the packet really has. VXLAN on other ports, such as 8472, stays
completed as in v12.

The same tunnel-header parsing could also address the first open item in
Michael's v7 cover letter, where an inner packet with a valid-looking L3
header at inner_nh_offset passes the checks. For the IANA ports of VXLAN
and GENEVE, the patch checks inner_nh_offset against the tunnel header.
In my tests, packets with a fake inner_nh were completed when small and
rejected when GSO, while honest ones went through unchanged. Other ports
cannot be told apart this way, so they are left as they are.

Both will be in v13, as separate patches.

