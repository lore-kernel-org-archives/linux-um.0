Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190A0606A31F
	for <linux-um@archiver.kernel.org>; Tue, 29 Dec 2026 15:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xX2og9yT;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Nw0aLhwk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6vEfBmh9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n11h26tIKBzCsOT0U7XJCicVEupqCmuFjud+ZGGVmZE=; b=xX2og9yTtwiJRfYb2cpqoG4Jt0
	USOOT3pDBA8gyFt9m5uz1/EAVmSRw2xWOBqkgYghiXCXLwQ7ZQUzOZJHu09lGY4qP01ghdcxJDn+/
	j55Z6He6lrQ366Fh3LzgkCkn/XcdMSZdGH1EtQf9eKTnBiVy6zYFM/j/FYQr7xrEXLei8/rfZWTVM
	U06FdujI6dI5LqW4lK9EJz8N+KyFYH4fOO/8Tm4EJ50Dc5gLlwf1mx58Mb8y00wC242VHduwR30xE
	7AHjx8Uz/DaS1/5kF9zIyRRuHCvPo+yUgo82eEV8oCkKuAT2djtiiqE+NypmXiLuZHzEzuZiL+y/e
	YWS7SroQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYxF-000000048ZE-1mEE;
	Tue, 29 Dec 2026 15:17:37 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYxC-000000048Yp-03f5
	for linux-um@lists.infradead.org;
	Tue, 29 Dec 2026 15:17:35 +0000
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798557449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=n11h26tIKBzCsOT0U7XJCicVEupqCmuFjud+ZGGVmZE=;
	b=Nw0aLhwklaNOWYP7BqQzezygAeJn+4lyjWB/j9KdoQcSEVgdML4w/YeFJ7x2eVGyyj/rEm
	8JoLFZasqvlYA8eygv1O11FI0xe8LcvEaRYiyvYveJTJQNkQVwQB0hinlZxBsZFwD1Ha1n
	6sBlIwoh2jtEDfKvWFoK5Yz+xhsznOW9SayYjima173v+n333WlFfsJXUJpOi5VWXDcrCx
	JyTP6BP0pygyBhpSikYu2LIU77hWRmxEwTCVBhXjl/OL1FSLIZ5nLgyfKop88NQiCNQpEd
	GRmVNa3LqujDxq/DAi5rBUG26N9sK+uLAmaVQah07fO2nz6dgwwg8LpI0/G2bg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798557449;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=n11h26tIKBzCsOT0U7XJCicVEupqCmuFjud+ZGGVmZE=;
	b=6vEfBmh9+5R3RRJjdiHaUIaXGvFzYGoTa9Qfon9+398Ixm/5yMANGiguzERh7F8Z3yJhMh
	fZTwQVmTYYFHJVCA==
Date: Tue, 29 Dec 2026 16:17:19 +0100
Subject: [PATCH] um: contain .lrodata within __end_rodata
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-uml-lrodata-v1-1-01af7cd4f63d@linutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NywqDMBBFf0VmbcCMD9r+iriIOuoUq3WSiCD+u
 7F1eeDcc3ewJEwWXtEOQitbnqcAOo6gGczUk+I2MGCChUZ8Kv8Z1Shza5xRjzzTOWk0aZZCWHy
 FOt5+tbL6s/X1mxp3JW5DaPHhxt3acZxlA2olhAAAAA==
X-Change-ID: 20261229-uml-lrodata-85415e12a343
To: Richard Weinberger <richard@nod.at>, 
 Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
 Johannes Berg <johannes@sipsolutions.net>
Cc: linux-um@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798557447; l=1396;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=j9rcFYeIRAvjLL3EgQvhImjt/MI+A8frQGZSgxv87XE=;
 b=7eCWS+E2NtFr5ku0gs57A6y4bV/HTa4WLE5e6GszW4wXnuqRp7Uje6mymfEKfEyaGbY2TBYWS
 2nO4g8TfQ3VDoBYy/7XS1Dt9ExJt4moGqpjfTMmFu/DPAX1KGkze4ri
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_071734_210607_25C7C8F4 
X-CRM114-Status: UNSURE (   5.78  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the new explicit placement of .lrodata means that it is not
contained within __start_rodata/__end_rodata anymore. Previously it
might have worked by accident due to the implicit orphan section
handling of the linker.

This breaks is_kernel_rodata() for such symbols and therefore
kfree_const() for string literals.

Manually override the __end_rodata label to also contain .lrodata.
PowerPC does the same.

Closes: https://lore.kernel.org/lkml/20261228145931-eba2f149-a7c3-4e07-8062-11a0e70d6619@linutronix.de/
Fixes: 779c65ede680 ("um: link .lbss/.ldata/.lrodata correctly")
Cc: stable@vger.kernel.org
Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 arch/um/include/asm/common.lds.S | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/um/include/asm/common.lds.S b/arch/um/include/asm/common.lds.S
index 7b0c6f8a9d4f..9083a0d420b1 100644
--- a/arch/um/include/asm/common.lds.S
+++ b/arch/um/include/asm/common.lds.S
@@ -13,6 +13,9 @@
 
   .lrodata : { *(.lrodata .lrodata.[0-9a-zA-Z_]* .lrodata..L*) }
 
+  . = ALIGN(4096);
+  __end_rodata = .;
+
   .unprotected : { *(.unprotected) }
   . = ALIGN(4096);
   PROVIDE (_unprotected_end = .);

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261229-uml-lrodata-85415e12a343

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>


