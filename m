Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB093606A68D
	for <linux-um@archiver.kernel.org>; Wed,  2 Dec 2026 03:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wdiPjyba
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Z0ezdayaNaf+krwCNdMa5gtNv+iaKeyLdTGEp5wBJGI=; b=wdiPjybaTKku94EhsVFePx/UhO
	IeUqCmQy5tLoCmSwt5E0cmpQKMvFKUxYlsBlzeon7z+hQDIRK03h100rao29//luqbGsI1vVZF04V
	4+WkxMTxyzb7ar4m3FJ3IkMwKZGow5BfOHoNCCA50R4aVKPTscBYUr3JIcu+V1PzTfAzB+489hBDC
	roGSji5l/ZgkGFC061sO5rKtc74+I6WS2EvfugsnE2GOuckg1M/pYtuJnK/9M11mUJO/2Z9dJMgPQ
	iHgbJCh515zQyFYZg/Sejwzh1yXdD75fznP+mP7gARUPBEzsSH+uY4Y9j4e4IRLqRKS3oTvJPNn4V
	tU0ELRJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbMP-0000000A8cR-0vHw;
	Wed, 02 Dec 2026 03:50:25 +0000
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbML-0000000A8aG-3CzN
	for linux-um@lists.infradead.org;
	Wed, 02 Dec 2026 03:50:23 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 76E05C92FA; Wed,  2 Dec 2026 12:50:18 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	=?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v9 0/6] more virtio-net csum hardening
Date: Wed, 02 Dec 2026 13:00:00 +0900
Message-ID: <20261202.rfcv9.41657.0.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_195022_025658_57835BB0 
X-CRM114-Status: GOOD (  13.27  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Michael's series again, now v9. Patches 1-4 and 6 are his; patch 5 is
mine. The only change since v8 is in patch 4, addressing the two points
the Sashiko AI review raised on it; what I changed is noted above my
sign-off there.

Changes since v8:
- Patch 4: has_eth is now derived from dev_has_header() as well as
  dev->type. TUNSETLINK can set an IFF_TUN device to ARPHRD_ETHER while
  its frames still start with the L3 header and it has no header-create
  op, so dev->type alone had packet_vnet_hdr_to_skb() validate csum_start
  against a phantom layout 14 bytes in.
- Patch 4: virtio_net_l3_start() records skb->protocol when it resolves
  it from the frame, so a later virtio_net_hdr_set_proto() cannot relabel
  an IPv6 frame as IPv4 for GSO_UDP_L4.

The two issues Michael listed as open in v7 are still open, hence the
RFC: the inner packet of a tunnel can have a valid header at
inner_nh_offset that overlaps the real transport header, and completing
the checksum at input breaks nf/BPF programs that edit the payload and
rely on CHECKSUM_PARTIAL.

For the has_eth change I put a kprobe on __dev_queue_xmit and sent, over
a TUNSETLINK'd tun via AF_PACKET with csum_start=34, a frame that is a
genuine IPv4/UDP datagram at offset 0 but whose source-address bytes also
read as an inner header (src 8.0.69.1 so bytes 12-13 are 0x0800 and the
bytes at offset 14 parse as an unfragmented IPv4/UDP header). Without the
change __dev_queue_xmit sees it with CHECKSUM_PARTIAL kept and csum_start
at offset 34, into the payload; with the change it is resolved, and a
plain partial checksum at the real offset is kept either way.

Patches 1-3, 5 and 6 are unchanged from v8 and were tested as described
there. Based on net e6474ead54b8, the same base as v8 and where the tests
ran; it also applies to current net (250b42eb17b7).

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
 include/linux/virtio_net.h               | 255 ++++++++++++++++++++++-
 include/net/netns/core.h                 |   1 +
 net/core/dev.c                           |   7 +
 net/core/net_namespace.c                 |   1 +
 net/core/sysctl_net_core.c               |  50 +++++
 net/packet/af_packet.c                   |  21 +-
 13 files changed, 394 insertions(+), 24 deletions(-)


base-commit: e6474ead54b8acecb8b0462dde2d77f46d2b7dc1
-- 
2.54.0 (Apple Git-157)


