Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067E1606A32D
	for <linux-um@archiver.kernel.org>; Fri,  4 Dec 2026 23:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O+7MzT5K;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mdQ1WxFS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+yTJDoJOqp8jdkghb9+wvZsjQmWWGR5VbSfCCIFtAbc=; b=O+7MzT5KO5atSJbPgYnWFZZQQu
	oARvoV3eQ5Wea+1ZO8WvmXmd+WK3mhyigH/2aBiV6gFu0nJ6MvA+V/LfE+9//L9p7gcZCPxF0tFbf
	Q1RtxGKpJdUcctvXEq5y92BRUA2GbJ1w809f4USF3PAgtN4Q13ulRUGMjoM1UnWYxdHoqUrfHtOny
	WfAwNbUqOrUOctoQr5JxXdducLHw63NyGEpH+6GvSzisQp+1zAC8EUl52a/lCMDLoIh+7R5E9xIC2
	vdYFrrrH4QiY9CfXvnqgQ0QwT+9P6NWEhiuFUAuGAbmSWY0X3p0ZVd2vXTG6gjUocaNoA9g6ZRcQw
	pNKpmb2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcaz-00000001jyf-1JaQ;
	Fri, 04 Dec 2026 23:21:41 +0000
Received: from mail-pj1-x1048.google.com ([2607:f8b0:4864:20::1048])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZcav-00000001jyH-1vyC
	for linux-um@lists.infradead.org;
	Fri, 04 Dec 2026 23:21:40 +0000
Received: by mail-pj1-x1048.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso1881831a91.3
        for <linux-um@lists.infradead.org>; Fri, 04 Dec 2026 15:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796426495; x=1797031295; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+yTJDoJOqp8jdkghb9+wvZsjQmWWGR5VbSfCCIFtAbc=;
        b=mdQ1WxFSuVqZPKCnzfYguRrtqTCdRuVBpQjErP98a+JIxZN0+sOxbMwv+5wTRzY/rO
         9lnW2d6lsuTbDLYztTRNwzyT5ridNTbHjWUlqs/zJrYghXfOOPDk0GtD3NFaYt51l4AW
         FBl/20AuKYlwHKW2W9RsqQJIFAvMyh/ieatWw0b6f4O8mFNBfFe+sSPC2GpV0Gkczhqs
         ZxhQuxr16IxAbsAUFVwUffRYbqeKQFft9ZSzJXoJz53vEFpEECKYdLS39Ok9dR6VeX8E
         KEq/fCcPA21HogLo0Vfl2XSuxkzCjf57xi/Qdk4JVrg2cI177KUYl3m4I72KU9f4rrWd
         pzuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426495; x=1797031295;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+yTJDoJOqp8jdkghb9+wvZsjQmWWGR5VbSfCCIFtAbc=;
        b=wcrqBw2uU7ppATZIKLcxLz5SkrF7jQ41TAZZ0JANmfJgOeAYHYz/W62ZF8UufkPFvu
         jorrQZfNhTtjUO8XmFhaOABZZ8aJuIjXhZwsk9akQYzSjI2U3KzuiFiCyEQvuBoeK0sC
         GPtUDaBbqLJmyFTEpACrbKtyB0fDKyyngIDPKJm1AMHGwAF0zaU9qe4PrdnU+PtUwy/K
         quvJ37EfpFJ8V75wdqFpgM3fgjaIPPYlAavAFogtkoAoQPDEcsNj5LisvfBST7mL7vEM
         Q7bp9by9f9Hv47TV9Iu56mMw2lZ1iWKc15gus7NZ3w+ydNI71wx7dT/0IihSSYOw6kOP
         Dfaw==
X-Forwarded-Encrypted: i=1; AL+hErEP1t40IrXJNsHYN+WePWpOaWQ/iy/Xhok3bBrQEYex5n6x3Z5M0PwynfiJK7h0Rc2QGkz5ybJfhA==@lists.infradead.org
X-Gm-Message-State: AB4q+uE9mTj64tautlexCEcrJVQKPleIAgByp1c4xQ5fB1aZWpfAc/8W
	rXVOl93eaiZzd/z8YFiw3bPz0y7ZTQbOH4ovPCZ6maQ/1LPvG6shb2Zvb7HTheqYKZxfD2y95w=
	=
X-Received: from pjsc6.prod.google.com ([2002:a17:90a:bf06:b0:3b0:944b:61fc])
 (user=elsk job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4d8c:b0:3b4:9a2:9a2f
 with SMTP id 98e67ed59e1d1-3b5e0653970mr3210582a91.14.1796426495358; Fri, 04
 Dec 2026 15:21:35 -0800 (PST)
Date: Fri,  4 Dec 2026 23:21:02 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204232102.1380500-1-elsk@google.com>
Subject: [PATCH] kbuild: avoid recursive make headers when HEADER_ARCH is set
From: HONG Yifan <elsk@google.com>
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: "=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?=" <thomas.weissschuh@linutronix.de>, Masahiro Yamada <masahiroy@kernel.org>, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, linux-kbuild@vger.kernel.org, 
	linux-um@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, HONG Yifan <elsk@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_152137_522491_C8D1876A 
X-CRM114-Status: UNSURE (   8.47  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When HEADER_ARCH is set (ARCH=um), the headers target spawns a recursive
$(MAKE) -f $(srctree)/Makefile HEADER_ARCH= SRCARCH=$(HEADER_ARCH) headers.
This re-runs $(version_h), scripts_unifdef, uapi-asm-generic, and
archheaders a second time.

Because headers is in no-dot-config-targets, the recursive sub-make skips
include/config/auto.conf and drops CONFIG_WERROR flags (-Werror and
-Wl,--fatal-warnings) from KBUILD_HOSTCFLAGS and KBUILD_HOSTLDFLAGS,
causing scripts/unifdef to be recompiled on every prepare build with
CONFIG_HEADERS_INSTALL=y and CONFIG_WERROR=y. During parallel builds, the
recursive $(build)=scripts scripts/unifdef also races with the scripts
target even when scripts depends on the outer scripts_unifdef.

arch/um/Makefile's archheaders target already invokes
ARCH=$(HEADER_ARCH) asm-generic archheaders, generating the required
arch/$(HEADER_ARCH)/include/generated/uapi/ headers. Invoke $(hdr-inst)
directly for include/uapi (passing SRCARCH for include/uapi/Kbuild) and
arch/$(or $(HEADER_ARCH),$(SRCARCH))/include/uapi instead of recursing
into top-level headers.

Investigation, verification, and patch drafting were assisted by Gemini.

Fixes: 268d191abc57 ("kbuild: implement CONFIG_HEADERS_INSTALL for Usermode Linux")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/CAABy=s2iGODbNUdjYFd3MHLsTWsoN3_L5=v4aTX_wW4C3n1_Rg@mail.gmail.com
Signed-off-by: HONG Yifan <elsk@google.com>
---
 Makefile | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/Makefile b/Makefile
index 5aac6f1b011e..d990a19e7839 100644
--- a/Makefile
+++ b/Makefile
@@ -1509,12 +1509,8 @@ hdr-inst := -f $(srctree)/scripts/Makefile.headersinst obj
 
 PHONY += headers
 headers: $(version_h) scripts_unifdef uapi-asm-generic archheaders
-ifdef HEADER_ARCH
-	$(Q)$(MAKE) -f $(srctree)/Makefile HEADER_ARCH= SRCARCH=$(HEADER_ARCH) headers
-else
-	$(Q)$(MAKE) $(hdr-inst)=include/uapi
-	$(Q)$(MAKE) $(hdr-inst)=arch/$(SRCARCH)/include/uapi
-endif
+	$(Q)$(MAKE) $(hdr-inst)=include/uapi SRCARCH=$(or $(HEADER_ARCH),$(SRCARCH))
+	$(Q)$(MAKE) $(hdr-inst)=arch/$(or $(HEADER_ARCH),$(SRCARCH))/include/uapi
 
 ifdef CONFIG_HEADERS_INSTALL
 prepare: headers

base-commit: 63fdb511c27afcebce797e3db580b3534ddfa639
-- 
2.56.1.915.g69d5ec7298-goog


