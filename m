Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF0B606A32C
	for <linux-um@archiver.kernel.org>; Fri,  4 Dec 2026 04:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2TIRM5SD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=g/nOn6dEcEYfz4tSGWr4ply5nFQeDEwFV3n7zbyfN/o=; b=2TIRM5SDVKEwe+2tbFliee2dRB
	v7UnQC4uS3eSu5a9PmNiphLi+BJ4+F07BKF96nqzDBDXeVtDZ8dmmB9nw8hvp+lavF9cahjN6c1CP
	XjI9M4zuSaLPye0wjPAxg+FPJmsHsyzn+PiAYnqC47b9sHR4mKbD/zpu23eZJPNJARHZE9YUxCzx3
	NyviyuUom1QXHJWC86dBlC9egYaGWrmoxc7sbZ70Kal0APD3ZVhc6qxU7hKF11AVogSiPivGAGKcF
	HCHhraIk4izylbTDYbmXyINJBpIRsPBCSN3hsIcxe03oO62cgsMk9ajeJjuuVbWapQ88paK7y4V3u
	zI4IHfGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKVS-0000000Ga4p-0zZg;
	Fri, 04 Dec 2026 04:02:46 +0000
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKUS-0000000GZyW-0Nob
	for linux-um@lists.infradead.org;
	Fri, 04 Dec 2026 04:02:30 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id E01BAC92FE; Fri,  4 Dec 2026 13:01:35 +0900 (JST)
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
Subject: [PATCH RFC net v11 0/6] more virtio-net csum hardening
Date: Fri, 04 Dec 2026 13:01:23 +0900
Message-ID: <20261204.rfcv11.99731.0.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_200154_555915_19F2C3CA 
X-CRM114-Status: GOOD (  10.54  )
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Michael's series again, now v11. Patches 1-4 and 6 are his; patch 5 is
mine. The only change since v10 is in patch 4.

Changes since v10:
- Patch 4: AF_PACKET took has_eth from dev->type, which TUNSETLINK can
  also change on an IFF_TAP device that still builds Ethernet headers.
  Its frames were then validated from the network header, so a non-IP
  EtherType with an IPv4 header behind it kept CHECKSUM_PARTIAL and a
  VLAN-tagged frame lost it. A device with eth_header_ops now counts as
  Ethernet too. Sashiko found this.

The two issues Michael listed as open in v7 are still open, hence the
RFC: the inner packet of a tunnel can have a valid header at
inner_nh_offset that overlaps the real transport header, and completing
the checksum at input breaks nf/BPF programs that edit the payload and
rely on CHECKSUM_PARTIAL.

Patches 1-3, 5 and 6 are unchanged from v10 and were tested as described
there. For patch 4 I sent, through AF_PACKET with a vnet header on a tap
that TUNSETLINK made ARPHRD_NONE, a plain IPv4/UDP frame, one with
EtherType 0x88cc and an IPv4/UDP header after it, and an 802.1Q-tagged
one, and looked at the skb at __dev_queue_xmit(): v11 keeps the partial
checksum on the first and the third and completes the second. The
TUNSETLINK'd IFF_TUN case from v9 behaves as before. Based on net
e6474ead54b8, the same base as v10; it also applies to current net
(90ae4042bd9f).

Michael S. Tsirkin (5):
  net: account for ingress-resolved virtio net hdr state
  um: vector: trim skbs before verifying the header
  virtio_net: parse tunnel csum_start little-endian
  net: resolve uncommon partial checksums at ingress
  net: add a sysctl to opt out of virtio net hdr checksum validation

Showta Ishizaki (1):
  net: virtio: compute the outer checksum of non-GSO tunnel packets

 Documentation/admin-guide/sysctl/net.rst |  19 ++
 arch/um/drivers/vector_kern.c            |   6 +-
 arch/um/drivers/vector_transports.c      |   4 +-
 drivers/net/tap.c                        |   4 +-
 drivers/net/tun.c                        |  44 +++-
 drivers/net/tun_vnet.h                   |   4 +-
 drivers/net/virtio_net.c                 |   2 +-
 include/linux/virtio_net.h               | 263 ++++++++++++++++++++++-
 include/net/netns/core.h                 |   1 +
 net/core/dev.c                           |   7 +
 net/core/net_namespace.c                 |   1 +
 net/core/sysctl_net_core.c               |  50 +++++
 net/packet/af_packet.c                   |  24 ++-
 13 files changed, 405 insertions(+), 24 deletions(-)


base-commit: e6474ead54b8acecb8b0462dde2d77f46d2b7dc1
-- 
2.54.0 (Apple Git-157)


