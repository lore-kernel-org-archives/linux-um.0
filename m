Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73F9606A32D
	for <linux-um@archiver.kernel.org>; Thu, 17 Dec 2026 16:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OehGWCAr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zsoQU6EOaeOStE+yozmwhsMV+UOOPjKO3p18K26hz8M=; b=OehGWCAr8W7Iky
	Ko8UT+QpX7IeH9gucbnh+rOGVdeFSrHEP0DwyAvQgeFdlBa/vfoCBxrhuRuz5Dt/cOGdZkQstZH+x
	eeg5+SUiGsga7dXZglhv7mT1o94L/t1ha7Nd1sJNTdlVLJrJ89tMjZ8jsRJjcBI1dDFVbFGRN5I1p
	rBFtVZ5NnNBYbuEDi0dTZnacFHm3ilNCKlo38hdsCpbQU60WoK2Bko4/T/3Pw4oLCgtMouJGIOoZQ
	V3uemGod4wwo0BDB5wZoOhpGgGxYG1luLRaXqiapol4Ryhws2aqzNGmoXqGf+ckw3UoMxY2Z8BQ9w
	TU1Nf5XI9gJZVzRh2jYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEkT-0000000HSsR-2fxH;
	Thu, 17 Dec 2026 16:54:33 +0000
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEkH-0000000HShW-3sbl
	for linux-um@lists.infradead.org;
	Thu, 17 Dec 2026 16:54:31 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 6C7EBC9344; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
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
Subject: [PATCH RFC net v14 05/15] selftests: net: tun: send the pseudo-header sum with NEEDS_CSUM
Date: Fri, 18 Dec 2026 01:54:05 +0900
Message-ID: <20261217165415.20980-6-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165415.20980-1-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_085422_288915_93F4DD03 
X-CRM114-Status: GOOD (  12.53  )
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

build_udp_packet_csum() summed udph->len bytes with the length still in
network byte order and the old checksum in place, and the tunnel tests
set VIRTIO_NET_HDR_F_NEEDS_CSUM on packets whose inner UDP checksum
field held that value instead of the pseudo-header sum.  Nothing
noticed: a CHECKSUM_PARTIAL packet is delivered without being verified.
When the checksum is completed in software it comes out wrong, and the
packet is dropped.

Sum the datagram, and leave the pseudo-header sum in the inner field
once the outer checksum has been taken over the completed one.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 tools/testing/selftests/net/tun.c            | 11 ++++++++++-
 tools/testing/selftests/net/tuntap_helpers.h | 11 +++++++++--
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/tun.c b/tools/testing/selftests/net/tun.c
index 34de2580e32e..041bba5952cd 100644
--- a/tools/testing/selftests/net/tun.c
+++ b/tools/testing/selftests/net/tun.c
@@ -938,7 +938,7 @@ static int build_gso_packet_into_tun(const FIXTURE_VARIANT(tun_vnet_udptnl) *
 	int tunnel_type = variant->tunnel_type;
 	int payload_len = variant->data_size;
 	int gso_size = variant->gso_size;
-	uint8_t *outer_udph, *cur = buf;
+	uint8_t *outer_udph, *inner_udph, *cur = buf;
 	void *sip, *dip, *smac, *dmac;
 	bool is_tap = variant->is_tap;
 
@@ -983,11 +983,20 @@ static int build_gso_packet_into_tun(const FIXTURE_VARIANT(tun_vnet_udptnl) *
 	else
 		cur += build_ipv6_header(cur, IPPROTO_UDP, 0, pktlen, dip, sip);
 
+	inner_udph = cur;
 	cur += build_udp_packet(cur, UDP_DST_PORT, UDP_SRC_PORT, payload_len,
 				inner_family, false);
 
 	build_udp_packet_csum(outer_udph, outer_family, false);
 
+	/* The virtio header asks for the inner checksum
+	 * (VIRTIO_NET_HDR_F_NEEDS_CSUM): the field then holds the sum of
+	 * the pseudo-header, which whoever completes the checksum starts
+	 * from.  The outer checksum above was taken over the completed
+	 * inner one, as local checksum offload would have it.
+	 */
+	build_udp_packet_csum(inner_udph, inner_family, true);
+
 	return cur - buf;
 }
 
diff --git a/tools/testing/selftests/net/tuntap_helpers.h b/tools/testing/selftests/net/tuntap_helpers.h
index d6c0437136ec..6fa213f4d5d1 100644
--- a/tools/testing/selftests/net/tuntap_helpers.h
+++ b/tools/testing/selftests/net/tuntap_helpers.h
@@ -334,9 +334,16 @@ static inline void build_udp_packet_csum(uint8_t *buf, int family,
 	sum = add_csum(buf - 2 * ipalen, 2 * ipalen);
 	sum += htons(IPPROTO_UDP) + udph->len;
 
-	if (!csum_off)
-		sum += add_csum(buf, udph->len);
+	if (csum_off) {
+		/* Left for the kernel to complete: the field holds the sum
+		 * of the pseudo-header, not its complement.
+		 */
+		udph->check = ~finish_ip_csum(sum);
+		return;
+	}
 
+	udph->check = 0;
+	sum += add_csum(buf, ntohs(udph->len));
 	udph->check = finish_ip_csum(sum);
 }
 
-- 
2.54.0 (Apple Git-157)


