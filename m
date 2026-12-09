Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD44B606A32F
	for <linux-um@archiver.kernel.org>; Wed,  9 Dec 2026 10:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xsiYs/Mn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ozHpYUpADPfJXWkWDtZg8CJ8xD61uH5ptWONf0Ajxq4=; b=xsiYs/MnfEiPAX6u5sOl8Enw2T
	K89+LdRTIbu+ridfjaMlnq23OftLWEL+0BWEBLF8JeqAhzcxPzznC9pMPo8zD0dB6JZx5eQinLgjD
	ASZaMQCm8x2Wq5IFjkEwn3R0/Y6oAKmN5bD2gqv0io5oy+pAvHvn99lgvVZlWQeJNNRmoCQYr/uXQ
	juJR0hAzRobkTjLe7xCAHt0BPklzsWaYRWAt8W+0Li3CnwvUI+ChPbOnlQ8ysRmwro5fPsu27KzS8
	dn00IgB8Ri/nW8fl/+ejk3mFSfppzLj8xH+zG+KmlJliOlquBuM7aDZRol+XXtDCG+xKXuCGvzIj2
	W2JLMpew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEmJ-0000000BX5W-3kr2;
	Wed, 09 Dec 2026 10:20:03 +0000
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbElE-0000000BWxN-1mS7
	for linux-um@lists.infradead.org;
	Wed, 09 Dec 2026 10:19:21 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id CFD2DC92FC; Wed,  9 Dec 2026 19:18:53 +0900 (JST)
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
Subject: [PATCH RFC net v13 00/10] more virtio-net csum hardening
Date: Wed, 09 Dec 2026 19:12:35 +0900
Message-ID: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_021911_834284_CDA55923 
X-CRM114-Status: GOOD (  15.10  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Michael's series again, now v13. Patches 1-4 and 7 are his; the others
are mine. The changes come from Sashiko's review of v12, and from one
mistake of mine in v12.

Changes since v12:
- Patch 1: vector_legacy_rx() no longer frees the skb a second time.
- Patch 4: the length check compares skb->len rather than pulling two
  bytes past the checksum field. The transport header is unset when
  validation fails. has_eth also needs hard_header_len >= ETH_HLEN, and
  a device without header_ops is validated only when the network header
  is at offset 0, so bond or team over an IFF_TUN device and SOCK_RAW on
  ppp or teql get their checksum completed as before. tun counts
  rx_csum_sw per CPU.
- Patch 5 is new. A team device takes the type of its first port while
  it is up; it now waits for senders before the port is enabled, and
  af_packet holds the RCU read lock from validation until the frame is
  queued.
- Patch 6: when the inner checksum has to be completed, the helper says
  so and skb->encapsulation is cleared. The outer headers are walked
  once. A packet with two Routing headers that both have segments left
  is dropped (RFC 8200, 4.1).
- Patch 7: the sysctl is read-only in a network namespace owned by
  another user namespace. With v12, root in a user namespace could open
  it for writing and pass the fd to root in the initial namespace.
  Whether validation is off is checked once, at the entry points.
- Patch 8: NSH is skipped only for the checksum check, no longer for the
  tunnel GSO checks.
- Patch 9 is new and is a proposal for the first issue Michael listed as
  open: on the IANA ports of VXLAN and GENEVE, inner_nh_offset is
  checked against the tunnel header in the packet. Other ports are left
  as they are.
- Patch 10 is new and fixes my mistake. A guest with HW_CSUM but no
  tunnel offload sends IPIP, GRE, VXLAN or GENEVE packets with
  csum_start at the inner transport header. v12 took these for a
  mismatch and completed every such checksum at ingress. For packets
  that are not GSO, one level of encapsulation is now followed.

Patches 9 and 10 are separate so that either can be dropped. Without
patch 10, overlay traffic from such guests costs a software checksum per
packet on the host.

The second open issue, completing the checksum at input under nf/BPF
programs that rely on CHECKSUM_PARTIAL, is still open, hence the RFC.

I ran the checks from v9 to v12 and the new ones on the base, on v12 and
on v13, in an arm64 VM. The only differences are the ones listed above.
For the team change, I changed the type of a team 100 times while
sending frames through it, and saw no failures and no warnings. Each
patch builds with W=1 and no new warnings; the um vector driver I built
but did not run.

Michael S. Tsirkin (5):
  net: account for ingress-resolved virtio net hdr state
  um: vector: trim skbs before verifying the header
  virtio_net: parse tunnel csum_start little-endian
  net: resolve uncommon partial checksums at ingress
  net: add a sysctl to opt out of virtio net hdr checksum validation

Showta Ishizaki (5):
  team: wait for senders when the device type changes
  net: virtio: compute the outer checksum of non-GSO tunnel packets
  virtio_net: validate checksum metadata behind NSH headers
  virtio_net: check inner_nh_offset against VXLAN and GENEVE headers
  virtio_net: accept the inner checksum of plain encapsulated packets

 Documentation/admin-guide/sysctl/net.rst |  19 +
 arch/um/drivers/vector_kern.c            |   7 +-
 arch/um/drivers/vector_transports.c      |   4 +-
 drivers/net/tap.c                        |   4 +-
 drivers/net/team/team_core.c             |  18 +-
 drivers/net/tun.c                        |  57 ++-
 drivers/net/tun_vnet.h                   |   4 +-
 drivers/net/virtio_net.c                 |   2 +-
 include/linux/virtio_net.h               | 615 ++++++++++++++++++++++-
 include/net/netns/core.h                 |   1 +
 net/core/dev.c                           |   7 +
 net/core/net_namespace.c                 |   1 +
 net/core/sysctl_net_core.c               |  60 +++
 net/packet/af_packet.c                   |  80 ++-
 14 files changed, 838 insertions(+), 41 deletions(-)


base-commit: 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2
-- 
2.54.0 (Apple Git-157)


