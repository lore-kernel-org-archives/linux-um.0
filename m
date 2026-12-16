Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAD6606A68A
	for <linux-um@archiver.kernel.org>; Wed, 16 Dec 2026 01:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hXhp0+1T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSW6+kbH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h1+k6xmeVbof4J2g0toQR8jnrzOLACj5+3Oq0h6jQ4c=; b=hXhp0+1T6e9T0R
	/obZuRqgCG3STExex+sr9h/FccDbei6f9pHgjvrubvpcM0LV4+FRhR/9o1wmdQRQbdO9htZIRN/ov
	uJ88ek308gwUufVEEzCh1LuTtde141/CGvLF/s3mIMkrM9kTwgqPa8IYckUDVxIJpGRCcijOp6R/N
	XgrKMBb1zNzqPfThsojiDOX98IQu4CAoxEkKYEydNANdcY5cgQvjHD3FLrdaYMPZuNRlx2B1rUuH4
	9tukd2zZ2iWkKftuYYaLdMOvzPqI0irxVAtpbxixsTlklMcGfyFoCrDgsXKQQRbFnaHPBVmmUuINm
	nK2f/yw8vYpfmcBdgUZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqS-0000000C2to-1bcV;
	Wed, 16 Dec 2026 01:30:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddqR-0000000C2t2-0Oh7
	for linux-um@lists.infradead.org;
	Wed, 16 Dec 2026 01:30:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D66E045439;
	Wed, 16 Dec 2026 01:30:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A821F01568;
	Wed, 16 Dec 2026 01:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384614;
	bh=h1+k6xmeVbof4J2g0toQR8jnrzOLACj5+3Oq0h6jQ4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dSW6+kbHeYW6HEWqK/NBb61OXKyAfCIq1HKdt/z4d7Xg0tQ6ZUB7Xm3TvGgykE4K/
	 l924TI/kvHUYzECZ+JdARNYNdPJWozAtcduiRTbyBZTGkqHFyNln4LIiL5REvtnwuk
	 x4E1NC6+azgsSO9nTJXs87zRT3ASxrmYEpte9JGItr8LeChhqLMoJIVgm2ft9GmZkf
	 3MSkw2OArxSsPpr4lxLsvpGa3grwh2dB9yig4yZLd2nib2QwbXzNo8nJB8GZFSyMfn
	 ixp9m/0BCOlmu09G9U8EHZjZHyeeiF/zjy2uvDFFYeI5//WIAV56vyqJDLGbuUNxql
	 OW7KtmOzMP/Iw==
From: Danilo Krummrich <dakr@kernel.org>
To: arnd@arndb.de,
	gregkh@linuxfoundation.org,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	graf@amazon.com,
	aliceryhl@google.com
Cc: linux-kernel@vger.kernel.org,
	linux-um@lists.infradead.org,
	aws-nitro-enclaves-devel@amazon.com,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 4/8] um: harddog: preserve errors from run_helper()
Date: Wed, 16 Dec 2026 02:29:45 +0100
Message-ID: <20261216012953.2904373-5-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216012953.2904373-1-dakr@kernel.org>
References: <20261216012953.2904373-1-dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

run_helper() already returns a negative errno on failure. Negating it
makes harddog_open() return a positive value, which triggers a warning
in do_dentry_open() and turns the original error into -EINVAL.

Pass the error through unchanged. This also fixes the sign of the errno
printed in the error message.

Returning positive error numbers would also interfere with the retry
logic introduced in misc_open() subsequently.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 arch/um/drivers/harddog_user.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/um/drivers/harddog_user.c b/arch/um/drivers/harddog_user.c
index 9ed89304975e..67359e256c0d 100644
--- a/arch/um/drivers/harddog_user.c
+++ b/arch/um/drivers/harddog_user.c
@@ -71,7 +71,7 @@ int start_watchdog(int *in_fd_ret, int *out_fd_ret, char *sock)
 	close(in_fds[1]);
 
 	if (pid < 0) {
-		err = -pid;
+		err = pid;
 		printk("harddog_open - run_helper failed, errno = %d\n", -err);
 		goto out_close_out;
 	}
-- 
2.56.1


