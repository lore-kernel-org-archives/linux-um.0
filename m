Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF2B606A68C
	for <linux-um@archiver.kernel.org>; Mon,  7 Dec 2026 17:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sSfwzHPx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fENU4/c4IL0MplulXG4xB8HPETHdupxJd4it7REzXOs=; b=sSfwzHPxQxAsLH
	bPIJtbHvrQ2xleUAU9tu0LfxL7y3zW9R1OvPDryIkLLN+dkwme7MCyiWmsQ4HZIyAOfwVTubfQeVy
	AEQcGLir0iuTH20wlP5FU+Rtke3SebxbCwf6yQmLcmTcammh0DQ1biyDUHgdcz1mob3rA4NLzgj87
	YFpVAHK1uDwwrYUS/7ZzqIaTHnlqWUberpnNll/k2Lrvf+MwqUtMCMXLvF5gDQefcKs8fGmOxrK0t
	LI9qI+zKk68DaDSCfG9vSWWaWH+x1FDiSDocCO92FdRt8vtigxOGQ9gN5VlAhN/XSz2d5EkrUM7Zq
	IQBKtRnwWom0zeXdewBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacrh-00000006loV-2NHe;
	Mon, 07 Dec 2026 17:51:05 +0000
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacre-00000006lke-3Y1G
	for linux-um@lists.infradead.org;
	Mon, 07 Dec 2026 17:51:04 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 23CF9C92F3; Tue,  8 Dec 2026 02:51:02 +0900 (JST)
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
Subject: [PATCH RFC net v12 7/7] virtio_net: validate checksum metadata behind
 NSH headers
Date: Tue, 08 Dec 2026 01:34:20 +0900
Message-ID: <20261207.rfcv12.87594.7.zakinko@snowrabbit.org>
In-Reply-To: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
References: <20261207.rfcv12.87594.0.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_095103_115737_C8E880AB 
X-CRM114-Status: GOOD (  13.46  )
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

The checksum validation only finds a transport header behind IPv4 or
IPv6, so a GSO packet with NSH in front of the IP header never matches
and is dropped.  The stack can segment such a packet: nsh_gso_segment()
skips the NSH headers and hands the rest to the GSO handler of the next
protocol.  tools/testing/selftests/net/nsh_gso.sh sends exactly this
through a packet socket with a vnet header, and fails.

Skip NSH headers the same way before looking for the IP header.  Only
IP directly behind NSH is followed; an inner Ethernet frame is left
unvalidated as before, so it is dropped when GSO and gets its checksum
completed otherwise.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 include/linux/virtio_net.h | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index 42a3ef34a0d6..199ede853602 100644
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
@@ -152,6 +185,9 @@ virtio_net_l3_start(struct sk_buff *skb, bool has_eth, int *nhoff,
 			if (!*proto)
 				return false;
 		}
+		if (*proto == htons(ETH_P_NSH) &&
+		    !virtio_net_nsh_l3_start(skb, nhoff, proto))
+			return false;
 	} else {
 		const struct iphdr *iph;
 
-- 
2.54.0 (Apple Git-157)


