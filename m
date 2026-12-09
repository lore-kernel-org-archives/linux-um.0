Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EB8606A68D
	for <linux-um@archiver.kernel.org>; Wed,  9 Dec 2026 10:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ec38WKYb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=h7DBEfrS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/6joBBOOgTzTvFrN+zHkgtG9ub97xsU1OhwgZVl1XiM=; b=Ec38WKYbXCE7ch
	A8xuodGSc9ItVCPmLjc6KWoKB4NoKOyD5oDJuoac/RyeHgrSupQelE0KeawoIJfN69Ngb2/c3M9ki
	rMO75ZD4P58NiRtehLDXDuhGi8isM+1lfr2cLbjN4uQInJv27WcLDNmK3l+9pKgqV9Nhr26Lhy+j6
	mpJBgsUrrsS5739gZZSHxpADO8LtsPGPl3RS8U2iqFerFmXdDG9tkDMcjWOfvcSzbYlNoS3TycHqN
	zW0IzDCMOhvUMHLPhdAAt72MCLoI0BSpym/ZvZaSH4o/ZQji/4Ng9JgDpvOSvnkbOMY2R6XHXEdDd
	uptfjyzliJw5nEoFSiRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEmY-0000000BX8q-17bd;
	Wed, 09 Dec 2026 10:20:18 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEm0-0000000BX2P-481B
	for linux-um@bombadil.infradead.org;
	Wed, 09 Dec 2026 10:20:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=/6joBBOOgTzTvFrN+zHkgtG9ub97xsU1OhwgZVl1XiM=; b=h7DBEfrSRVXaNnB/2ULaLkem7u
	RYIGqx5CIdmvDOERn42kl4RWqoCX5F6dGz+Q3IknrPTYLeSLD9T3hDLBKl833Qpq+wKTRqr5c/6Ht
	RyuQB4KiQq2mGbaM7R2gQSVfF+Ys/nYVVZR2Xlbw4P2FvA62IdCyFC2QSLtBzUq3t6xqWOlMg17/J
	9WcUjtV18h+dPgDL3tiohkKWvWloafb5Mwsazye5V/0xXoRkQHw3oZdLHhOuNUJqi27uHHjl2cvNz
	rpncJFBSGk6kPmbTlHznSZR0I8gZrnqgoTBx36VvVrgpTud3dRuwB0fsBa94Dqi49mSnR+W/2+qqi
	BZX9h18g==;
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by casper.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbElf-00000005khf-1zNS
	for linux-um@lists.infradead.org;
	Wed, 09 Dec 2026 10:19:41 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A342EC936F; Wed,  9 Dec 2026 19:19:12 +0900 (JST)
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
Subject: [PATCH RFC net v13 09/10] virtio_net: check inner_nh_offset against
 VXLAN and GENEVE headers
Date: Wed, 09 Dec 2026 19:12:35 +0900
Message-ID: <20261209.rfcv13.71530.9.zakinko@snowrabbit.org>
In-Reply-To: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_101924_285032_688F7FC5 
X-CRM114-Status: GOOD (  13.49  )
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

For a UDP tunnel GSO packet the inner network header is where the
sender says it is.  The inner packet can carry bytes that parse as a
valid IP header at that offset while the real inner header, and so
the real inner transport header, lies elsewhere; the checksum
validation then matches csum_start against a header the device will
not use.

On the IANA ports of VXLAN and GENEVE the offset follows from the
tunnel header in the packet, so check inner_nh_offset against it.
Other ports cannot be told apart and are left as they are.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 include/linux/virtio_net.h | 83 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 80 insertions(+), 3 deletions(-)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index 972f5f773f8b..c7ba78499d85 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -15,7 +15,9 @@
 #include <net/nsh.h>
 #include <net/tcp.h>
 #include <net/tun_proto.h>
+#include <net/geneve.h>
 #include <net/udp.h>
+#include <net/vxlan.h>
 #include <uapi/linux/tcp.h>
 #include <uapi/linux/virtio_net.h>
 
@@ -735,6 +737,79 @@ virtio_net_ip6_final_dst(struct sk_buff *skb, unsigned int nhoff,
 			     dst, sizeof(*dst));
 }
 
+/* Is the inner network header where the tunnel header puts it?
+ * inner_nh_offset is a sender claim; an inner packet can carry
+ * something that parses as a valid L3 header at the claimed offset
+ * while the real one, and so the real transport header, is elsewhere.
+ * For the IANA ports of VXLAN and GENEVE the real offset follows from
+ * the tunnel header, so check the claim against it.  Other ports
+ * cannot be told apart here, and are left as they are.
+ */
+static inline bool
+virtio_net_tnl_inner_nh_ok(struct sk_buff *skb, unsigned int outer_th,
+			   unsigned int inner_nh, __be16 inner_proto)
+{
+	const struct udphdr *uh;
+	unsigned int off;
+	__be16 proto;
+	int depth;
+
+	off = outer_th + sizeof(*uh);
+	if (!pskb_may_pull(skb, off))
+		return false;
+	uh = (const void *)(skb->data + outer_th);
+
+	switch (ntohs(uh->dest)) {
+	case IANA_VXLAN_UDP_PORT: {
+		const struct vxlanhdr *vxh;
+
+		if (!pskb_may_pull(skb, off + sizeof(*vxh)))
+			return false;
+		vxh = (const void *)(skb->data + off);
+		/* RFC 7348 5: the I flag is set for a valid VNI. */
+		if (!(vxh->vx_flags & VXLAN_HF_VNI))
+			return false;
+		off += sizeof(*vxh);
+		proto = htons(ETH_P_TEB);
+		break;
+	}
+	case GENEVE_UDP_PORT: {
+		const struct genevehdr *gnvh;
+
+		if (!pskb_may_pull(skb, off + sizeof(*gnvh)))
+			return false;
+		gnvh = (const void *)(skb->data + off);
+		/* RFC 8926 3.4: version 0; opt_len counts 4-byte words. */
+		if (gnvh->ver != 0)
+			return false;
+		off += sizeof(*gnvh) + gnvh->opt_len * 4;
+		proto = gnvh->proto_type;
+		break;
+	}
+	default:
+		return true;
+	}
+
+	if (proto == htons(ETH_P_TEB)) {
+		if (!pskb_may_pull(skb, off + ETH_HLEN))
+			return false;
+		proto = ((const struct ethhdr *)(skb->data + off))->h_proto;
+		off += ETH_HLEN;
+		for (depth = 0; eth_type_vlan(proto); depth++) {
+			const struct vlan_hdr *vh;
+
+			if (depth == VLAN_MAX_DEPTH ||
+			    !pskb_may_pull(skb, off + VLAN_HLEN))
+				return false;
+			vh = (const void *)(skb->data + off);
+			proto = vh->h_vlan_encapsulated_proto;
+			off += VLAN_HLEN;
+		}
+	}
+
+	return off == inner_nh && proto == inner_proto;
+}
+
 /* Fill in the outer UDP checksum of a tunnel packet that is not GSO.
  * While the inner checksum is still CHECKSUM_PARTIAL this is local
  * checksum offload, as udp_set_csum() does for udp_tunnel_xmit_skb(),
@@ -908,9 +983,11 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 
 	/* NEEDS_CSUM is set, so this is CHECKSUM_PARTIAL. */
 	if (unlikely(!virtio_net_hdr_validate_disabled(skb) &&
-		     !virtio_net_csum_partial_ok_at_offset(skb, gso_inner_type,
-							   inner_nh,
-							   inner_proto))) {
+		     (!virtio_net_tnl_inner_nh_ok(skb, outer_th, inner_nh,
+						 inner_proto) ||
+		      !virtio_net_csum_partial_ok_at_offset(skb, gso_inner_type,
+							    inner_nh,
+							    inner_proto)))) {
 		/* __virtio_net_hdr_to_skb set the transport header to
 		 * csum_start: unset it, as virtio_net_hdr_to_skb_checked()
 		 * does.
-- 
2.54.0 (Apple Git-157)


