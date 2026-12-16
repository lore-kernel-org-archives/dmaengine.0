Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379425;
	b=tTzFZOQru33pm7m9zLOLFdrvBXLoCt88/+UPSkWziJQQsgsbitlLXUgGb1pTrKdlx9eH
	 G3aTKphe9aRnG0avL3Do4dE9feHzQazhbkka+Rb6qYmVm+tt0n9QaBeoOB9q6yMHifiMw
	 RPRM8KZCzdZ2p7TnhEiUF7nLwapgU/vrKaB15Cfdbengs+I1+uI1r6tmqMRWWATsWNKeQ
	 Nk8aqHgSuapZFyN4gtvDiDyc9XR+FZnpuZPt/rNJu/6xXukiKuUELxDlqduRMvbXCBwKq
	 qOHgFb9rjOY/sL3su/Rg+xfMPGlwGjzMFfQMAVhe8sW+N7k3NYQI/DMXJafyBmbT5Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
	b=mg2FhR9/sqESqp/6JuI+OAxg//DeEt50ne9ep3+KChf7N2kebi11YnwztGgE7cWF2FBG
	 M+saH2G1gNkVM0wmdb0bRFnzcBP5lQLEqbBZqnKTwc6H9cJtsFgjmfp3Stu1DkRs5RU8X
	 1yz/XpfwwNNSRcQbAonUt1Z7bee+Ir1ZPkyoRlko36g9CHUCzM3N8kNTq/tI0pnPObssm
	 GVIwmbkhLOz/HH6EsNcdWULptk8fu5CHOszxLsa2hStZA3E/TTPj9+tZzGKw66gnxq6sO
	 k7S5hXKzhgt5ZFNHRsN+u+Oixm1WQe4McbgCFYxKW9VDHB7ABchjSlTpMqkFYL+IxDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWp8Ll9n;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB6A60A380A
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB6A60A380A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWp8Ll9n
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86579a5c818so902027a34.2
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379424; x=1797984224; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=PWp8Ll9n4Ny0VJwb4nLUSIc4OLXDbZN90TxwCYO5hfdLP+3WWZF39PZxcnvct9Nlsa
         rkV6cuvEkveFrxE+hdA8P6kgpxD2u2q38YikCeFCkESVVm2bvnCUuyGWf1hyhzn81CJb
         uqNQ+qFFJuU6ie1hoO4iP+4YuC+KWTuKyl8vspN6EDDjcRlp3zWKmBpzLIqFztKpsJrV
         ZH/B44hxB2WYjICAsKWtrgwLiL8ej+YDQA0MFoyZ/Q0DUnisTmiHHT0cEXA7vdYKgfkd
         uZ53SiPJ91FKvwC4QUgy/QFhLwVyZw6YqBRmt4RSKWLPfvnXB96ncN007vuOMzBgSBfd
         UZnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379424; x=1797984224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sV85h4NF+w9jyO83+77EaahiLPoE5Ka5NtfcIu6gFgs=;
        b=czzlOdkSx0BqFhi5K6faqm0p2lE8ifU3OJsYT0TYVf+vsUjUQ4gLUpTlmk8ndGk6+O
         2qTok0xO3smktWFxJSL+NewRbObRRTjpTvL9wEnVW0zlI0c00wcgNUuZKMjNJDJffyd7
         jzBIRv8KwEiyxsUSBbwZ2Xku2+luhmTFd6JsFmlSsdSfQH2JdZ745oi+2r8GiX4cpzZ8
         QMqEFvGiHuVykRYG7UulZsIEdV29lvwZ11ZHGLudroYOpd58gq5uvwluzE4b+MDsQi6x
         J+AGLy697oLahQecVnscRrgXffk56e24SwpwsAzEAgR5TTTugZcOGrKWouqEYqGzMulO
         uRdg==
X-Forwarded-Encrypted: i=1; AL+hErE7lz44Ug7EP3/pT++yVMnxOE4SO+suO7ju/2ICyzdXYv1F12QjxfFcnJl+uhJIuVpeexX6o1DGVw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEL4TKwvuBE/tjICBcL0JckQS1hAseEjWm5dhooeoz3DSWzSev
	g7rYGQtP4cJOyb1Kq+5zxNif3A2utN5l+K6k1BylXN9jXWiyezzpcOJi
X-Gm-Gg: AZFdTZeWSPH6sySejnVX3lgNS7Hnz3o/p/n3UdLd1V12PsRAjbfDT4/BADR5CVQ0Yoy
	9Y4ah0ClnMfnGyGQbp2NA6zIS4IB3RWPi/kfeB3GS5OB5+nT3GHa2c3VC5DB/KY8kkPOjtx+ICR
	JKh2xU9MXtXVu5P+ZzarF3h5Ff4whGEHms9FfdvnEeZEtv5QrvelC7vsOaLmfv23C+jOC/rCDNl
	rxJS3H7ajXXGTwSqRjtCbcSpsZUHe2CMq9Gdt0sKYoI32v/s6njSyhhcTpJgrep3sUaUSLG7D5b
	KXQRqqC327LxDWxnPmtl25nqRWvjhdvDBtSiGUCWuQF32euKWNQY2E0dRsjzSTKerRAQ1BwGGQP
	2V7AoF1yALyXneik2gSh0V0MhUNVvhVeyXtoziv4wV8gr1Vu1sztrmm9Rivu4MD02flKrmDoi8Z
	9bmsPEqDiqmo7/jbX3AF8BIMcwzQ6BjGa8eJqnqHG8POPZMFhDj06ywIOF4BkRkxigXuCi1UfK7
	l/5SuGeBW6sglvlcCgJbYIX4Xxwhfpp6OTMsYRPfpI0F8RQItTLHMCbykO8d4O5UadsA/Aqw8uG
	LSvG+1UzqUpvbc5HUO/m15GJaoCrJLw+rYj2+2AwqFtBiMGAZrUKolp0N3ZboaujpxYPzEHA1oy
	n0xvSKAN2f9OufVu2bWiGhhsl5pzGrS8tVnEyC1MaJa6LYCoTDSCt7JhI49c+E4Cv9wgClpnFXT
	SIyMn9ngeJ50pSz5TJ4EYmZZobqg/xNdc6Fmk2ooK0Qd1GqcuMATjZcrH7qooZuGSAI0O+tpcMF
	3g=
X-Received: by 2002:a05:6830:411a:b0:862:9deb:85c1 with SMTP id 46e09a7af769-8661cc5097dmr303192a34.14.1797379424286;
        Tue, 15 Dec 2026 16:03:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:10 -0700
Subject: [PATCH v5 11/16] dmaengine: virt-dma: share the DMAengine
 synchronization callback
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-11-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.li@oss.nxp.com>, 
 Frank Li <Frank.Li@nxp.com>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>
X-Mailer: b4 0.17-dev

Several virt-dma drivers implement device_synchronize with a wrapper that
only converts the DMA channel and calls vchan_synchronize(). Provide
vchan_dma_synchronize() with the DMAengine callback signature so these
drivers can assign it directly.

Use it in the next patch to wait for sun6i callbacks after stopping the
channel and preventing further completions.

Suggested-by: Frank Li <Frank.li@oss.nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com> # hsu, idma64, virt-dma
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com> # stm32, virt-dma
Reviewed-by: Keguang Zhang <keguang.zhang@gmail.com> # loongson1, virt-dma
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..6329c58f285a 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -250,4 +250,19 @@ static inline void vchan_synchronize(struct virt_dma_chan *vc)
 	vchan_dma_desc_free_list(vc, &head);
 }
 
+/**
+ * vchan_dma_synchronize - DMAengine callback to synchronize a virtual channel
+ * @chan: DMA channel to synchronize
+ *
+ * Use as device_synchronize when device_terminate_all has stopped the channel
+ * and prevented new callbacks from being scheduled. This waits for callbacks
+ * and frees terminated descriptors through vchan_synchronize().
+ *
+ * Context: non-atomic context, with no locks held that callbacks need.
+ */
+static inline void vchan_dma_synchronize(struct dma_chan *chan)
+{
+	vchan_synchronize(to_virt_chan(chan));
+}
+
 #endif

-- 
2.53.0

