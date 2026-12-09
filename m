Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE09606A686
	for <linux-um@archiver.kernel.org>; Wed,  9 Dec 2026 10:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sNtYuZwg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=dNOIe0/N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T+kvFtpz78DNaVBebCtpGsxw64nD4J+0MmBrcysOhfY=; b=sNtYuZwgkkwW3E
	Z1dl2jd5QNHgOumENEoQdxcMdAXPqGozl/17mLT+4RIoLqlqURCyU/QTEOnXy+ozUWM4oLk35yX0A
	9fTPH8RFS5+bM1uSFcmvhKWUk3ueeWCRzjt8Q7+oz1W9YvqJM8RvC2vEs77QeOdWRAPobIkGMmrvh
	K6EK2yYWJa3HLAuYemy/ivna1HDDq5GQGZPRWmRxV/ZN583plSZ2DZvTEN0NE7S6CNmKZpKVepOM+
	w0ys7OsBRMoyEKrcsE8ORs11RDR7IW0J9GDjcD4n6XOspIVbwjgoVgIdaiwfp9zaQiaCenszzwslj
	sQEIbjfYmIdzwR96Ce6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEmd-0000000BXHw-0Ux7;
	Wed, 09 Dec 2026 10:20:23 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEm1-0000000BX2R-40VN
	for linux-um@bombadil.infradead.org;
	Wed, 09 Dec 2026 10:20:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=T+kvFtpz78DNaVBebCtpGsxw64nD4J+0MmBrcysOhfY=; b=dNOIe0/NKvcmMOUCcnRegVf+Ur
	Z7+mfw/Ufs3ypSNttRd07jvJDvOfo5pD+qJyDWJjjoUkxHRyUnRtkITW52gmgUKPQwEm/8X9X8mSE
	Su/Nv6lfqM6uF6SKKbmv11gx42rq1tCLQL0Ae9TcpmLxqZtbSDXdQYDWuydTDGjjJQTJ+fliUTGQf
	UW8qt+KE0nHvLQDeEYldWvApK4MsZt98ckVgZ2EQOEuti7xmKfsoNMC1YwjTaIFMZXGy6ccyZmjg0
	VV6Z/Q1saNR0PHv09C56bnR7Q8tk2o1Fk/6nfC/EISmuKgwT5gjzvzf/wAE0iPRUlImzyNstk/DU+
	8bT+JnlA==;
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by casper.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbElf-00000005knu-1nm8
	for linux-um@lists.infradead.org;
	Wed, 09 Dec 2026 10:19:44 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 5DA26C9368; Wed,  9 Dec 2026 19:19:06 +0900 (JST)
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
Subject: [PATCH RFC net v13 06/10] net: virtio: compute the outer checksum of
 non-GSO tunnel packets
Date: Wed, 09 Dec 2026 19:12:35 +0900
Message-ID: <20261209.rfcv13.71530.6.zakinko@snowrabbit.org>
In-Reply-To: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_101924_288478_DAC5EBE7 
X-CRM114-Status: GOOD (  28.01  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A packet may be tagged as UDP tunnel GSO and still be too small to
segment. Then nothing consumes the pseudo-header seed the sender left in
the outer UDP checksum. The GSO layer is not run, and transmit checksum
offload completes only the inner checksum, so the seed goes out as the
outer checksum.

Zeroing it is not an option either: IPv6 receivers drop a zero UDP
checksum unless the tunnel opted in (RFC 6935, RFC 6936).

Compute the outer checksum when VIRTIO_NET_HDR_F_UDP_TUNNEL_CSUM asks
for one: with local checksum offload while the inner checksum is still
partial, or by a full sum once the inner one was completed in software
because its metadata did not match the packet. Such packets no longer
need to be dropped.

Local checksum offload needs an even number of bytes between the outer
UDP header and the inner transport header, and the datagram to end
where the frame ends. The offsets are the sender's and the frame can
be padded, so when either does not hold the inner checksum is
completed first and the full sum is used. A UDP length that does not
fit the frame is refused on both paths.

The addresses come from the outer header in the frame and the length
from the UDP header. With an IPv6 Routing header that has segments
left, the destination is the final one (RFC 8200, section 8.1), read
from a type 2 or a segment routing header; a packet with a Routing
header of another type is dropped.

udp_set_csum() is not used: it is built with CONFIG_INET, which
virtio_net does not depend on.

Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
Suggested-by: Willem de Bruijn <willemb@google.com>
Suggested-by: Chris Arges <carges@cloudflare.com>
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 include/linux/virtio_net.h | 227 +++++++++++++++++++++++++++++++++++--
 1 file changed, 218 insertions(+), 9 deletions(-)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index 5ffb7075e8ea..c77aaec34d29 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -6,10 +6,13 @@
 #include <linux/ip.h>
 #include <linux/ipv6.h>
 #include <linux/netdevice.h>
+#include <linux/seg6.h>
 #include <linux/udp.h>
 #include <net/ip.h>
+#include <net/ip6_checksum.h>
 #include <net/ipv6.h>
 #include <net/tcp.h>
+#include <net/udp.h>
 #include <uapi/linux/tcp.h>
 #include <uapi/linux/virtio_net.h>
 
@@ -561,7 +564,7 @@ static inline unsigned int virtio_l3min(bool is_ipv6)
  */
 static inline bool
 virtio_net_tnl_offsets_ok(struct sk_buff *skb, bool has_eth, bool outer_isv6,
-			  unsigned int outer_th)
+			  unsigned int outer_th, int *outer_nh)
 {
 	int nhoff;
 	__be16 proto;
@@ -575,9 +578,175 @@ virtio_net_tnl_offsets_ok(struct sk_buff *skb, bool has_eth, bool outer_isv6,
 	if (!virtio_net_l4_start(skb, nhoff, proto, &thoff, &ip_proto))
 		return false;
 
+	*outer_nh = nhoff;
 	return ip_proto == IPPROTO_UDP && outer_th == thoff;
 }
 
+/* RFC 8200 8.1: with a Routing header the pseudo-header carries the
+ * final destination, which at the sender is the last element of that
+ * header.  A type 2 header has one address (RFC 6275 6.4.1) and the
+ * segment routing header lists the last segment first (RFC 8754 2), so
+ * for both it is the address behind the fixed part.  Other types are
+ * not followed.
+ */
+static inline int
+virtio_net_ip6_final_dst(struct sk_buff *skb, unsigned int nhoff,
+			 struct in6_addr *dst)
+{
+	unsigned int start = nhoff + sizeof(struct ipv6hdr);
+	unsigned int off = nhoff;
+	const struct ipv6hdr *ip6h;
+	struct ipv6_opt_hdr _hp;
+	struct ipv6hdr _ip6h;
+	bool found = false;
+	int cnt = 0;
+	u8 nexthdr;
+
+	BUILD_BUG_ON(offsetof(struct rt2_hdr, addr) !=
+		     offsetof(struct ipv6_sr_hdr, segments));
+
+	ip6h = skb_header_pointer(skb, nhoff, sizeof(_ip6h), &_ip6h);
+	if (!ip6h)
+		return -EINVAL;
+	nexthdr = ip6h->nexthdr;
+
+	/* Walk every extension header, not to the first Routing header
+	 * as ipv6_find_hdr() would: with two that both have segments
+	 * left there is no one final destination to take, and RFC 8200
+	 * 4.1 has a Routing header occur once at most, so drop it.  One
+	 * with no segments left names no other destination than the
+	 * IPv6 header does.
+	 */
+	while (ipv6_ext_hdr(nexthdr) && nexthdr != NEXTHDR_NONE) {
+		const struct ipv6_opt_hdr *hp;
+		unsigned int len;
+
+		if (++cnt > IP6_MAX_EXT_HDRS_CNT)
+			return -EINVAL;
+		hp = skb_header_pointer(skb, start, sizeof(_hp), &_hp);
+		if (!hp)
+			return -EINVAL;
+		if (nexthdr == NEXTHDR_FRAGMENT)
+			len = sizeof(struct frag_hdr);
+		else if (nexthdr == NEXTHDR_AUTH)
+			len = ipv6_authlen(hp);
+		else
+			len = ipv6_optlen(hp);
+
+		if (nexthdr == NEXTHDR_ROUTING) {
+			const struct ipv6_rt_hdr *rh;
+			struct ipv6_rt_hdr _rh;
+
+			rh = skb_header_pointer(skb, start, sizeof(_rh), &_rh);
+			if (!rh)
+				return -EINVAL;
+			if (rh->segments_left) {
+				if (found)
+					return -EINVAL;
+				if (rh->type != IPV6_SRCRT_TYPE_2 &&
+				    rh->type != IPV6_SRCRT_TYPE_4)
+					return -EINVAL;
+				if (len < sizeof(struct rt2_hdr))
+					return -EINVAL;
+				found = true;
+				off = start;
+			}
+		}
+		nexthdr = hp->nexthdr;
+		start += len;
+	}
+
+	if (!found)
+		return skb_copy_bits(skb, nhoff +
+				     offsetof(struct ipv6hdr, daddr),
+				     dst, sizeof(*dst));
+	return skb_copy_bits(skb, off + offsetof(struct rt2_hdr, addr),
+			     dst, sizeof(*dst));
+}
+
+/* Fill in the outer UDP checksum of a tunnel packet that is not GSO.
+ * While the inner checksum is still CHECKSUM_PARTIAL this is local
+ * checksum offload, as udp_set_csum() does for udp_tunnel_xmit_skb(),
+ * and needs the transport header at @outer_th; @nhoff is the outer
+ * network header virtio_net_tnl_offsets_ok() found.  Once the inner
+ * checksum has been completed the datagram is summed in full.
+ *
+ * The pseudo-header comes from the frame, not from the seed the sender
+ * put in uh->check: the addresses of the outer IP header, or the final
+ * destination in an IPv6 Routing header, and the length of the UDP
+ * header, which skb->len exceeds when the frame is padded.
+ *
+ * udp_set_csum() itself is not used: it is built with CONFIG_INET,
+ * which virtio_net does not depend on.
+ *
+ * Returns 1 if the inner checksum had to be completed in software, as
+ * virtio_net_hdr_tnl_to_skb() does, 0 otherwise, <0 on failure.
+ */
+static inline int
+virtio_net_tnl_set_outer_csum(struct sk_buff *skb, bool outer_isv6,
+			      int nhoff, unsigned int outer_th)
+{
+	struct in6_addr daddr6;
+	struct udphdr *uh;
+	__wsum csum;
+	int len, err;
+	int ret = 0;
+
+	if (outer_isv6 && virtio_net_ip6_final_dst(skb, nhoff, &daddr6))
+		return -EINVAL;
+
+	err = skb_ensure_writable(skb, outer_th + sizeof(*uh));
+	if (err)
+		return err;
+
+	/* len is from the frame: bound it before it is used. */
+	uh = (struct udphdr *)(skb->data + outer_th);
+	len = ntohs(uh->len);
+	if (len < sizeof(*uh) || len > skb->len - outer_th)
+		return -EINVAL;
+
+	/* lco_csum() takes the inner checksum, once completed, to cancel
+	 * out of the outer sum.  That holds when the inner sum ends where
+	 * the datagram ends, and an even number of bytes after the UDP
+	 * header.  The offsets are the sender's and the frame can be
+	 * padded: if either fails, complete the inner checksum first.
+	 */
+	if (skb->ip_summed == CHECKSUM_PARTIAL &&
+	    ((skb_checksum_start_offset(skb) - outer_th) & 1 ||
+	     outer_th + len != skb->len)) {
+		err = skb_checksum_help(skb);
+		if (err)
+			return err;
+		uh = (struct udphdr *)(skb->data + outer_th);
+		ret = 1;
+	}
+
+	uh->check = 0;
+	if (skb->ip_summed == CHECKSUM_PARTIAL) {
+		csum = lco_csum(skb);
+	} else {
+		/* Sum the datagram alone: uh->len, not skb->len - outer_th,
+		 * which also counts non-zero Ethernet padding and so
+		 * miscomputes the outer checksum.
+		 */
+		csum = skb_checksum(skb, outer_th, len, 0);
+	}
+
+	if (outer_isv6) {
+		const struct ipv6hdr *ip6h = (void *)(skb->data + nhoff);
+
+		uh->check = udp_v6_check(len, &ip6h->saddr, &daddr6, csum);
+	} else {
+		const struct iphdr *iph = (void *)(skb->data + nhoff);
+
+		uh->check = udp_v4_check(len, iph->saddr, iph->daddr, csum);
+	}
+	if (uh->check == 0)
+		uh->check = CSUM_MANGLED_0;
+
+	return ret;
+}
+
 /*
  * Return value:
  * 0 - success
@@ -598,6 +767,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 	u8 gso_inner_type, gso_tunnel_type;
 	__be16 inner_proto;
 	bool outer_isv6, inner_isv6;
+	int outer_nh;
 	int ret;
 
 	gso_tunnel_type = hdr->gso_type & VIRTIO_NET_HDR_GSO_UDP_TUNNEL;
@@ -645,7 +815,8 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 	if (ret)
 		return ret;
 
-	if (!virtio_net_tnl_offsets_ok(skb, has_eth, outer_isv6, outer_th))
+	if (!virtio_net_tnl_offsets_ok(skb, has_eth, outer_isv6, outer_th,
+				       &outer_nh))
 		return -EINVAL;
 
 	/* In case of USO, the inner protocol is still unknown and
@@ -664,15 +835,27 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 
 	inner_proto = inner_isv6 ? htons(ETH_P_IPV6) : htons(ETH_P_IP);
 
-	/* NEEDS_CSUM is set, so this is CHECKSUM_PARTIAL.  A packet whose
-	 * inner metadata does not match cannot be segmented, and completing
-	 * the inner checksum alone would leave the outer one to the seed
-	 * the sender put there.
-	 */
+	/* NEEDS_CSUM is set, so this is CHECKSUM_PARTIAL. */
 	if (unlikely(!virtio_net_csum_partial_ok_at_offset(skb, gso_inner_type,
 							   inner_nh,
-							   inner_proto)))
-		return -EINVAL;
+							   inner_proto))) {
+		/* __virtio_net_hdr_to_skb set the transport header to
+		 * csum_start: unset it, as virtio_net_hdr_to_skb_checked()
+		 * does.
+		 */
+		skb_unset_transport_header(skb);
+
+		ret = __virtio_net_resolve_csum_partial_mismatch(skb);
+		if (ret > 0 && hdr->flags & VIRTIO_NET_HDR_F_UDP_TUNNEL_CSUM) {
+			int err = virtio_net_tnl_set_outer_csum(skb, outer_isv6,
+								outer_nh,
+								outer_th);
+
+			if (err < 0)
+				return err;
+		}
+		return ret;
+	}
 
 	skb_set_inner_protocol(skb, inner_proto);
 	if (hdr->flags & VIRTIO_NET_HDR_F_UDP_TUNNEL_CSUM) {
@@ -686,6 +869,32 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 	skb->inner_mac_header = inner_nh + skb_headroom(skb);
 	skb->transport_header = outer_th + skb_headroom(skb);
 	skb->encapsulation = 1;
+
+	if (!skb_is_gso(skb)) {
+		/* Too small to segment.  Senders do tag small packets with
+		 * GSO headers, e.g. packetdrill sets gso_type and gso_size
+		 * with --mss, whatever the packet size.  Nothing consumes
+		 * the seed the sender left in the outer uh->check without
+		 * GSO, so compute the outer checksum if one was asked for.
+		 */
+		skb_shinfo(skb)->gso_type &= ~(SKB_GSO_UDP_TUNNEL_CSUM |
+					       SKB_GSO_UDP_TUNNEL);
+		if (hdr->flags & VIRTIO_NET_HDR_F_UDP_TUNNEL_CSUM) {
+			ret = virtio_net_tnl_set_outer_csum(skb, outer_isv6,
+							    outer_nh,
+							    outer_th);
+			if (ret < 0)
+				return ret;
+			/* The inner checksum was completed in software:
+			 * nothing is left to offload in the inner packet,
+			 * as on the mismatch path above.
+			 */
+			if (ret)
+				skb->encapsulation = 0;
+			return ret;
+		}
+	}
+
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)


