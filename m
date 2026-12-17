Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C3F606A32D
	for <linux-um@archiver.kernel.org>; Thu, 17 Dec 2026 16:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JrFT2EYW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=218Uq5JPSF1VIgksvnGQAOiqByQ1uT+Uduv48R6/yds=; b=JrFT2EYWukIUIU
	aTua0F1H2WbPW/Bki2WOpLF/wkRFuGDepDXhUCmO5FSUQRBF2M6z1oGkKTUKdCUHHn8o8t/ftVkkQ
	T4jyCo6LHEYOpv1fi9MDByFfYbj0uNz0ymmrZwXQjTnOcY9ukoe4hReilLn0hXii8aFA201Mx8VIl
	uGY0LTaROpbzpb4tM2Ie0NNH9tAJ2ly+gjEXrnwMXQFehcVszxn+grv05mpmZ6uIfKa4rKsWihVO9
	1515CZcaZMElUVouPt1wrqk8UPRe1i5SyfdN+jaqaD9snkNU0dZbJhuDCBh7buTIV6pR6ym0u/ND2
	1EjmEfnV1JXDevQOKiMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEkf-0000000HT3r-18wL;
	Thu, 17 Dec 2026 16:54:45 +0000
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEkQ-0000000HShu-2ZIB
	for linux-um@lists.infradead.org;
	Thu, 17 Dec 2026 16:54:42 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id C11DBC935D; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Jay Vosburgh <jv@jvosburgh.net>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v14 11/15] virtio_net: validate checksum metadata behind NSH headers
Date: Fri, 18 Dec 2026 01:54:11 +0900
Message-ID: <20261217165415.20980-12-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165415.20980-1-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085430_958501_F223250F 
X-CRM114-Status: GOOD (  14.35  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The checksum validation only finds a transport header behind IPv4 or
IPv6, so a GSO packet with NSH in front of the IP header never matches
and is dropped.  The stack can segment such a packet: nsh_gso_segment()
skips the NSH headers and hands the rest to the GSO handler of the next
protocol.  tools/testing/selftests/net/nsh_gso.sh sends exactly this
through a packet socket with a vnet header, and fails.

Skip NSH headers the same way before looking for the IP header.  Only
IP directly behind NSH is followed; an inner Ethernet frame is left
unvalidated as before.

Without an Ethernet header the protocol is taken from the IP version
nibble, which NSH does not have.  A tun device without IFF_NO_PI is
given NSH with the protocol in struct tun_pi: take it from
skb->protocol there, as the stack does.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 include/linux/virtio_net.h | 50 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index f002c556004c..485caa7ddd0d 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -12,7 +12,9 @@
 #include <net/ip.h>
 #include <net/ip6_checksum.h>
 #include <net/ipv6.h>
+#include <net/nsh.h>
 #include <net/tcp.h>
+#include <net/tun_proto.h>
 #include <net/udp.h>
 #include <uapi/linux/tcp.h>
 #include <uapi/linux/virtio_net.h>
@@ -114,6 +116,37 @@ static inline bool virtio_net_hdr_validate_disabled(struct sk_buff *skb)
 	return disabled;
 }
 
+/* nsh_gso_segment() gives up once the GSO recursion count passes
+ * IP_TUNNEL_RECURSION_LIMIT, and the IP header behind NSH counts too.
+ */
+#define VIRTIO_NET_NSH_MAX_DEPTH	4
+
+/* Skip NSH headers as nsh_gso_segment() does, to the IP header behind
+ * them.  An Ethernet frame or MPLS behind NSH is not followed.
+ */
+static inline bool
+virtio_net_nsh_l3_start(struct sk_buff *skb, int *nhoff, __be16 *proto)
+{
+	int depth;
+
+	for (depth = 0; *proto == htons(ETH_P_NSH); depth++) {
+		const struct nshhdr *nsh;
+		unsigned int len;
+
+		if (depth == VIRTIO_NET_NSH_MAX_DEPTH)
+			return false;
+		if (!pskb_may_pull(skb, *nhoff + NSH_BASE_HDR_LEN))
+			return false;
+		nsh = (const struct nshhdr *)(skb->data + *nhoff);
+		len = nsh_hdr_len(nsh);
+		if (len < NSH_BASE_HDR_LEN)
+			return false;
+		*proto = tun_p_to_eth_p(nsh->np);
+		*nhoff += len;
+	}
+	return true;
+}
+
 /* Where does the L3 header start, and what protocol is it?
  * With @has_eth, the frame starts with an Ethernet header, possibly
  * followed by VLAN tags. Otherwise the L3 header starts at the network
@@ -161,6 +194,15 @@ virtio_net_l3_start(struct sk_buff *skb, bool has_eth, int *nhoff,
 		 */
 		if (*nhoff < 0 || (unsigned int)*nhoff >= skb->len)
 			return false;
+		/* NSH has no version nibble to tell it by (RFC 8300 2.2
+		 * has a 2-bit version of 0): here only the sender says so,
+		 * as tun does from the protocol in struct tun_pi.  The
+		 * stack goes by the same claim.
+		 */
+		if (skb->protocol == htons(ETH_P_NSH)) {
+			*proto = skb->protocol;
+			return true;
+		}
 		/* No L2 header to cross-check with: take the protocol
 		 * from the IP version at the network header.
 		 */
@@ -284,6 +326,14 @@ virtio_net_csum_partial_ok(struct sk_buff *skb, bool has_eth,
 	if (!virtio_net_l3_start(skb, has_eth, &nhoff, &proto))
 		return false;
 
+	/* Here only: virtio_net_l3_start() is shared with the UDP tunnel
+	 * GSO checks, and a tunnel GSO packet behind NSH is not one the
+	 * stack segments.
+	 */
+	if (proto == htons(ETH_P_NSH) &&
+	    !virtio_net_nsh_l3_start(skb, &nhoff, &proto))
+		return false;
+
 	return virtio_net_csum_partial_ok_at_offset(skb, hdr_gso_type, nhoff,
 						   proto);
 }
-- 
2.54.0 (Apple Git-157)


