Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F6E606A334
	for <linux-um@archiver.kernel.org>; Wed,  9 Dec 2026 10:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FlGYLEUp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=ePujPzYY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3e2PgBsBMNRK6eFfvijPaBkcge2LjDVwjd8HLhfyr68=; b=FlGYLEUpDgNQ1/
	syidWVCa69v+IJAxXjlCMy3+0TTEMtlpDUlOgSoLAy7yQVmIIGwbrVLEhCUgQjtqx1MB9ZGRmDd38
	n+4miCODPXZkJsF6AoTutEYuhdYvcZ7hb2hPqGF0LxFXNTLCGitBkDkpkpc9AqpOSZmOiYh1M8E9M
	NEz/NuwCB+h1TfSu5+UHEe4R1MLKZwqRwn6Sso3WjKRCBR6/r9l7jgRa3HLAiYNO7ta+wk69YD5Mo
	krooN+Vk2zPBET0Qackx6s+I+sJEdURpZMF3nsca9Axc+voCVYiu844lI9WBmZ0rRZK0E6NcpuGrC
	9oRila5SjIhYgZViVU1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEmL-0000000BX7W-2iiC;
	Wed, 09 Dec 2026 10:20:05 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEm0-0000000BX2O-2Afy
	for linux-um@bombadil.infradead.org;
	Wed, 09 Dec 2026 10:20:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=3e2PgBsBMNRK6eFfvijPaBkcge2LjDVwjd8HLhfyr68=; b=ePujPzYYv/jJ8dWuk5oRL/yMxr
	GZV5p8IoBrg0Tsfbn1ONiMFzOtjxh0CrjjD3pxrgG/JYf3I+7kI+s5kFii3FpfdoUF3u8Engmt47y
	ZOUjPH449eAzJRUVmFMudQ4iQD84wGw9ZuQW7NLUr0W684C6asoR373ahzLXc0UBZ+a1OZt/BfG6u
	fSOkfNdnlIl3m/8xSpOGq8pkbgoBqETHufhJvfQCWkhKuIcY8vLDihpyhtxruTFOawbf/X+m9YU+1
	o2pMuGuHJW/I7gbT/akWUbUzM+OaAeydpgOaI53OSzM3LKzWVnV24JBfmYwxQn950lowYOwVvpJD+
	0yBrbEsQ==;
Received: from bambi.snowrabbit.org ([182.48.54.220])
	by casper.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbElf-00000005knX-23ZH
	for linux-um@lists.infradead.org;
	Wed, 09 Dec 2026 10:19:43 +0000
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 74617C936A; Wed,  9 Dec 2026 19:19:08 +0900 (JST)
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
Subject: [PATCH RFC net v13 07/10] net: add a sysctl to opt out of virtio net
 hdr checksum validation
Date: Wed, 09 Dec 2026 19:12:35 +0900
Message-ID: <20261209.rfcv13.71530.7.zakinko@snowrabbit.org>
In-Reply-To: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
References: <20261209.rfcv13.71530.0.zakinko@snowrabbit.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_101924_281825_9B652A1D 
X-CRM114-Status: GOOD (  26.29  )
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

From: Michael S. Tsirkin <mst@redhat.com>

The ingress validation as implemented earlier in this
series is stricter than what it replaced: GSO
packets whose checksum metadata matches no transport header are
dropped, and non-GSO ones get their checksum completed in place.
Such packets used to pass with the metadata unvalidated,
and with no overhead.

I judge that this should not affect any deployments, but there is still
some risk that it does.  In case a deployment depends on them anyway,
provide a per-netns switch to get the old behavior back:

echo 0 > /proc/sys/net/core/virtio_net_hdr_validate

The default is validating.

Cc: Björn Töpel <bjorn@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
[showta: rebased; virtio_net_tnl_offsets_ok() is not subject to the knob:
 the tree checks the outer headers unconditionally; v12: read the
 netns under RCU, not every caller is in an RCU section; the knob
 also covers the frames af_packet does not validate]
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 Documentation/admin-guide/sysctl/net.rst | 19 ++++++++
 include/linux/virtio_net.h               | 33 ++++++++++++-
 include/net/netns/core.h                 |  1 +
 net/core/dev.c                           |  7 +++
 net/core/net_namespace.c                 |  1 +
 net/core/sysctl_net_core.c               | 60 ++++++++++++++++++++++++
 6 files changed, 120 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/sysctl/net.rst b/Documentation/admin-guide/sysctl/net.rst
index fe43e8595958..22faaebfcf09 100644
--- a/Documentation/admin-guide/sysctl/net.rst
+++ b/Documentation/admin-guide/sysctl/net.rst
@@ -246,6 +246,25 @@ processes are dropped unless socket option SOF_TIMESTAMPING_OPT_TSONLY is set.
 Default: 1 (on)
 
 
+virtio_net_hdr_validate
+-----------------------
+
+When processing packets with a virtio net header (through tun, tap, a
+packet socket or a virtio network device) that request checksum offload
+(VIRTIO_NET_HDR_F_NEEDS_CSUM), validate the packet: complete the checksum
+in software, or drop the packet where the header does not match it.
+
+When disabled, the header is trusted not to corrupt the packet, and the
+checksum is offloaded to hardware (or not verified if it never reaches
+hardware). This is only safe if no protocol is processing the packets.
+
+The setting is per network namespace, but only writable by the host
+root: it is read-only in a network namespace owned by a user namespace
+other than the initial one, so root there cannot disable the validation.
+
+Default: 1 (on)
+
+
 wmem_default
 ------------
 
diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index c77aaec34d29..f002c556004c 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -5,6 +5,7 @@
 #include <linux/if_vlan.h>
 #include <linux/ip.h>
 #include <linux/ipv6.h>
+#include <linux/jump_label.h>
 #include <linux/netdevice.h>
 #include <linux/seg6.h>
 #include <linux/udp.h>
@@ -89,6 +90,30 @@ static inline struct iphdr *virtio_net_ip4_parse(struct sk_buff *skb,
 	return (struct iphdr *)(skb->data + nhoff);
 }
 
+/* Defined in net/core/dev.c, enabled while any network namespace
+ * has net.core.virtio_net_hdr_validate set to 0.
+ */
+DECLARE_STATIC_KEY_FALSE(virtio_net_hdr_validate_disabled_key);
+
+static inline bool virtio_net_hdr_validate_disabled(struct sk_buff *skb)
+{
+	const struct net *net;
+	bool disabled;
+
+	if (!static_branch_unlikely(&virtio_net_hdr_validate_disabled_key))
+		return false;
+
+	/* Not every caller is in an RCU section, and the device can
+	 * change netns while tun_get_user() or packet_snd() run.
+	 */
+	rcu_read_lock();
+	net = dev_net_rcu(skb->dev);
+	disabled = !READ_ONCE(net->core.sysctl_virtio_net_hdr_validate);
+	rcu_read_unlock();
+
+	return disabled;
+}
+
 /* Where does the L3 header start, and what protocol is it?
  * With @has_eth, the frame starts with an Ethernet header, possibly
  * followed by VLAN tags. Otherwise the L3 header starts at the network
@@ -448,7 +473,12 @@ virtio_net_hdr_to_skb_checked(struct sk_buff *skb,
 		return ret;
 
 	old_protocol = skb->protocol;
+	/* Failsafe: a namespace opted out of the validation, trust the
+	 * checksum metadata as before.  Checked here, once per packet, and
+	 * in virtio_net_hdr_tnl_to_skb(); the helpers below do not.
+	 */
 	if (likely(skb->ip_summed != CHECKSUM_PARTIAL ||
+		   virtio_net_hdr_validate_disabled(skb) ||
 		   (can_validate &&
 		    virtio_net_csum_partial_ok(skb, has_eth, hdr->gso_type))))
 		return 0;
@@ -836,7 +866,8 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 	inner_proto = inner_isv6 ? htons(ETH_P_IPV6) : htons(ETH_P_IP);
 
 	/* NEEDS_CSUM is set, so this is CHECKSUM_PARTIAL. */
-	if (unlikely(!virtio_net_csum_partial_ok_at_offset(skb, gso_inner_type,
+	if (unlikely(!virtio_net_hdr_validate_disabled(skb) &&
+		     !virtio_net_csum_partial_ok_at_offset(skb, gso_inner_type,
 							   inner_nh,
 							   inner_proto))) {
 		/* __virtio_net_hdr_to_skb set the transport header to
diff --git a/include/net/netns/core.h b/include/net/netns/core.h
index 9ef3d70e5e9c..02ce232fe9a9 100644
--- a/include/net/netns/core.h
+++ b/include/net/netns/core.h
@@ -18,6 +18,7 @@ struct netns_core {
 	u8	sysctl_txrehash;
 	u8	sysctl_tstamp_allow_data;
 	u8	sysctl_bypass_prot_mem;
+	u8	sysctl_virtio_net_hdr_validate;
 
 #ifdef CONFIG_PROC_FS
 	struct prot_inuse __percpu *prot_inuse;
diff --git a/net/core/dev.c b/net/core/dev.c
index c39a588d9c0a..b727607a7d10 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -128,6 +128,7 @@
 #include <linux/if_vlan.h>
 #include <linux/ip.h>
 #include <net/ip.h>
+#include <linux/virtio_net.h>
 #include <net/mpls.h>
 #include <net/route.h>
 #include <linux/ipv6.h>
@@ -2429,6 +2430,12 @@ EXPORT_SYMBOL(tcf_sw_enabled_key);
 
 DEFINE_STATIC_KEY_FALSE(netstamp_needed_key);
 EXPORT_SYMBOL(netstamp_needed_key);
+
+/* Enabled while any network namespace has net.core.virtio_net_hdr_validate
+ * set to 0.
+ */
+DEFINE_STATIC_KEY_FALSE(virtio_net_hdr_validate_disabled_key);
+EXPORT_SYMBOL(virtio_net_hdr_validate_disabled_key);
 #ifdef CONFIG_JUMP_LABEL
 static atomic_t netstamp_needed_deferred;
 static atomic_t netstamp_wanted;
diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
index 217021eeab13..8c61892d94c6 100644
--- a/net/core/net_namespace.c
+++ b/net/core/net_namespace.c
@@ -401,6 +401,7 @@ static __net_init void preinit_net_sysctl(struct net *net)
 	net->core.sysctl_optmem_max = 128 * 1024;
 	net->core.sysctl_txrehash = SOCK_TXREHASH_ENABLED;
 	net->core.sysctl_tstamp_allow_data = 1;
+	net->core.sysctl_virtio_net_hdr_validate = 1;
 	net->core.sysctl_txq_reselection = msecs_to_jiffies(1000);
 }
 
diff --git a/net/core/sysctl_net_core.c b/net/core/sysctl_net_core.c
index 473c162736d6..fc4e0e9e865d 100644
--- a/net/core/sysctl_net_core.c
+++ b/net/core/sysctl_net_core.c
@@ -18,6 +18,8 @@
 #include <linux/slab.h>
 #include <linux/sched/isolation.h>
 #include <linux/hex.h>
+#include <linux/virtio_net.h>
+#include <linux/jump_label.h>
 
 #include <net/ip.h>
 #include <net/sock.h>
@@ -693,6 +695,43 @@ static struct ctl_table net_core_table[] = {
 	},
 };
 
+/* Protects changes to virtio_net_hdr_validate_disabled_key and each
+ * net->core.sysctl_virtio_net_hdr_validate.  The packet path reads
+ * the value without a lock.
+ */
+static DEFINE_MUTEX(virtio_net_hdr_validate_mutex);
+
+static int virtio_net_hdr_validate_sysctl(const struct ctl_table *table,
+					  int write, void *buffer,
+					  size_t *lenp, loff_t *ppos)
+{
+	u8 *value = table->data;
+	u8 old, new;
+	int ret;
+
+	/* Root in a user namespace must not be able to weaken the
+	 * validation for the network namespace it controls.
+	 */
+	if (write && !capable(CAP_NET_ADMIN))
+		return -EPERM;
+
+	mutex_lock(&virtio_net_hdr_validate_mutex);
+
+	old = READ_ONCE(*value);
+	ret = proc_dou8vec_minmax(table, write, buffer, lenp, ppos);
+	new = READ_ONCE(*value);
+	if (write && !ret && old != new) {
+		if (new)
+			static_branch_dec(&virtio_net_hdr_validate_disabled_key);
+		else
+			static_branch_inc(&virtio_net_hdr_validate_disabled_key);
+	}
+
+	mutex_unlock(&virtio_net_hdr_validate_mutex);
+
+	return ret;
+}
+
 static const struct ctl_table netns_core_table[] = {
 #if IS_ENABLED(CONFIG_RPS)
 	{
@@ -752,6 +791,15 @@ static const struct ctl_table netns_core_table[] = {
 		.extra1		= SYSCTL_ZERO,
 		.extra2		= SYSCTL_ONE
 	},
+	{
+		.procname	= "virtio_net_hdr_validate",
+		.data		= &init_net.core.sysctl_virtio_net_hdr_validate,
+		.maxlen		= sizeof(u8),
+		.mode		= 0644,
+		.proc_handler	= virtio_net_hdr_validate_sysctl,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= SYSCTL_ONE
+	},
 	/* sysctl_core_net_init() will set the values after this
 	 * to readonly in network namespaces
 	 */
@@ -816,6 +864,16 @@ static const struct ctl_table *netns_core_table_dup(struct net *net)
 		if (tbl[i].data == &sysctl_wmem_max)
 			break;
 
+		/* Only CAP_NET_ADMIN in the initial user namespace may
+		 * turn the validation off.  The write check in the handler
+		 * sees the writer, not the opener: a user namespace root
+		 * could open it and pass the fd on.  So it cannot be
+		 * opened for writing in a namespace that root owns.
+		 */
+		if (tbl[i].data == &init_net.core.sysctl_virtio_net_hdr_validate &&
+		    net->user_ns != &init_user_ns)
+			tbl[i].mode &= ~0222;
+
 		tbl[i].data += (char *)net - (char *)&init_net;
 	}
 	for (; i < table_size; ++i)
@@ -856,6 +914,8 @@ static __net_exit void sysctl_core_net_exit(struct net *net)
 	tbl = net->core.sysctl_hdr->ctl_table_arg;
 	unregister_net_sysctl_table(net->core.sysctl_hdr);
 	BUG_ON(tbl == netns_core_table);
+	if (!net->core.sysctl_virtio_net_hdr_validate)
+		static_branch_dec(&virtio_net_hdr_validate_disabled_key);
 #if IS_ENABLED(CONFIG_RPS)
 	kfree(net->core.rps_default_mask);
 #endif
-- 
2.54.0 (Apple Git-157)


