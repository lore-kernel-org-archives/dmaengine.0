Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375352;
	b=XcddXcIwLA20/tHMk5bgOMFR5NjudA5dnxrhSG2sjE1ROQb88K1aIFxfb+2fzB2IINXD
	 +W/7VRZtt/PhtoAbrKaFu7860eS9gPLHleI3FdzSF0Gtvcr0xFwmx2NWL5+0PNjXoMnwr
	 2InbAeemG5vCCprH1WXNYxLgZyLkzzkEh8YPblKNqU3moqivYV3cCubAdPt4E+G3KQxAp
	 XCzRemZ5F6B5iHZ33ETtFcXlU6XOu0qMYyfElg3f5ECWemf7r7wZSHczVc8MKCjt3S1S+
	 hH/jNk/qBEfVnZDy494cKNmA77QvkJl95D05E6ZfQp0759/KERLzGX1GNUegVFAyVHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=he/ugDU0FWSagobQ5xLsKSAwKwN1rm8DdrUwrlnzY+I=;
	b=Av6mc5G0KG0cuNqPQQl+NdsmV/YNBOTSoYRfO8lsIrXYaxi/hFgPm8ZNLig2+5YCQloE
	 vWOjw4hN/7zHuFHan7Yn0EvZQ8w6KDzt4KDRPkOWqSqxGATl3sU92XFxNOepeAu1k5bAP
	 AeVABMgbegV3SGgmMrJwZiupcVB9ImWwN9i81mQc+JVmMYDrrymjmazYZeMwM1xEl2TEh
	 Y0RecRYQnUOuM4RI9FZfRDaMrkEb4ocVXpeS5Pk8E+Nn36/2AVkB8OwaC5CDi/1BJ977u
	 oiGc/dyBsDw3yM4pGHbO71J5Xl5RsHjF1l/IigMSV9TlVjD67NDe8MkY5c6/82FX/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2qkeksL;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52313606A329
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 22:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52313606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2qkeksL
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4b28d9537bcso896011b6e.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 14:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375351; x=1797980151; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=he/ugDU0FWSagobQ5xLsKSAwKwN1rm8DdrUwrlnzY+I=;
        b=C2qkeksLd7dU53p5wpbRlVOpe4m2xWfDV1UiE+Tela+sm3+OZXLacDVgX3w5GZYPE8
         8X0NJSeRFwk81q0MYoVjJgqd2B5kybD/uYbJFR/9mlSipLGloVRgESsebZH3T6qer3bX
         m2I1BaKtQPvav6HFZoYD14Ad0aqsmCHg07Paq+TZs9ZkSmZnKaTG3aFaD5sE49ua1X0B
         Sq3yy7KsiaWXPZkGP8Ytyfb9j0DYZA9aLq1NHNVUafgTK3jTtm4Mubf5MCkOAxPBqZqM
         vlA4wxg1vkCSx3GiIxvZphObdrz8ZE6kwGmXEKzAvV9bhZu3T9SQlmfiY0SZG1BYc6ph
         JtRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375351; x=1797980151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=he/ugDU0FWSagobQ5xLsKSAwKwN1rm8DdrUwrlnzY+I=;
        b=p9RpKFzt4AZ8B4qZyp0yR69bjf3vXb2NKsDP5Kgwsxh/KssWGYfn4Yx6R2BZxf4XO1
         Tg9HxJ9qQdbdX0qExdaCrENHw4knF2uFSOHVBtwaI2M4P/I2/xke124F2RelCsAJisiR
         YorUiIVrKEE71YIRpEDIn7a1nmKFioeDvfM05uz+bcswkyiAvmDEIdvP6JeqlEtYzlVj
         ovIuBH4Cpy9Nv0dXg8vqE9QGd2BGCchSI0qOe9SHcZxxETb/0zKSkRRWItCF/RMJAGU6
         j8x49dtvc+Zt+ToDgpsjlcMG9jBCej0/Sif9btgG0JToVIoa4NUa7ZtgtJSjms1hFY+b
         di/A==
X-Gm-Message-State: AB4q+uEM0tMmT2tJlo07QvFXXP0n2ZKXF3Vw5l3zrzRzPzk+nnk+x8gV
	dIGCgqqZgj4NymN837b86M+joBlzJsR91eWQbjyp0KrD0H8i/Esz3yqIEH7T5d9E
X-Gm-Gg: AZFdTZcDMaztnE1CG9Tonv94yGm7vz0OWo3VVG3we79IVXsm08M5LBoO1yVOdC7bsQu
	y/fYLm4zJhUWG4VWexhwX8ZZU6ytMDNtE1nT9mrs+WSkW7DQbDYY3JtTjL1Y8WRq5JBwIV5JsYj
	isJhIzIEoxkt9+frm8RFQVpqcSsmODEbUcMYZIReUD0laarxpAVv5OIHXXYZXke7dLY9IoCkabS
	82ZRU7oc2Qcu3mukNSy0ix3AVQ+wB/kMbXJV/A+oj7AIUkgqKD6jnsN1HBiv7rNLfsQe2Hodsq6
	LklepKZgGP2X+bb4OypVcIswg1acxknMlfYWSx4iwCeFnnxO89ZbCyFSHCW8U0ozVapImau/mx3
	4YhTA2iIIMmbMWo8bJBn9jB2kORWFf4LGsuL3CABEhf/V/YC1EZ6GLPLi50NuSyrXgamZjJhT8+
	JDu34wil2tYKeoe/UR767s4mdM+swYzmDA+qiuaoZJk5GNhv6A668hT911y9yfKhXICTY/cX0fD
	iS9hG/73Hn6y64T/9SWlM1VfqLOMHW2nMPmo11ItOXyNZTSFOm0gXXqcBP6kjKwqQWmiRi/cJog
	0nh1RAzQaV6vAXNWV0HACmsSEqUCJ6chKVCV9EYHa1Lqujho4BZXvY+ilyke1ic1HqIauCd0REP
	6jjB8C6pevbDL1Or8fT8JKdovUcyWyIiIVacbGtOinvzdMlBMc6f/afp2BKLgCzrGeMDouikw6y
	WLupBb/7iM0DUt+NnoIRZTnb6fk2RZ27kb1m5ta8DbWiPGDzfO5Mb6mGKNjx8X3pS1vgWcWp9yP
	sLlThaDJc0n0QKP3zH2VHwb6nI=
X-Received: by 2002:a05:6808:c121:b0:4a4:64b0:bf5e with SMTP id 5614622812f47-5824280957fmr196492b6e.2.1797375351027;
        Tue, 15 Dec 2026 14:55:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:40 -0700
Subject: [PATCH v4 1/8] dmaengine: virt-dma: share callback-safe descriptor
 retirement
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-1-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A cyclic callback can retain its descriptor after the tasklet drops the
virtual-channel lock. Collecting and freeing that descriptor during
atomic termination does not wait for the callback, and clearing
vc->cyclic alone only cancels a callback which has not started.

Add vchan_terminate_engine_owned_descriptors() to clear a pending
cyclic callback and collect submitted, issued and completed
descriptors. Retain the active cyclic descriptor until synchronization
drains callbacks, while returning the other collected descriptors for
immediate reclamation. The tasklet remains responsible for descriptors
it has already detached.

Leave prepared descriptors on desc_allocated: the client still owns
them and may submit them after terminating earlier work. Freeing
channel resources, unlike termination, still releases these
descriptors.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..6fbee63d0e16 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -163,6 +163,32 @@ static inline void vchan_terminate_vdesc(struct virt_dma_desc *vd)
 		vc->cyclic = NULL;
 }
 
+/**
+ * vchan_terminate_engine_owned_descriptors - retire work until callbacks drain
+ * @vc: virtual channel to terminate
+ * @retained: active descriptor which may still be used by a callback
+ * @head: receives descriptors which can be freed immediately
+ *
+ * The caller must hold vc.lock and prevent further callback publication.
+ * Submitted, issued and completed descriptors are moved to @head, except for
+ * @retained, which stays on desc_terminated until vchan_synchronize() drains
+ * callbacks. The caller may free @head after dropping vc.lock. Prepared
+ * descriptors remain available for submission. The completion tasklet owns
+ * descriptors it already detached.
+ */
+static inline void vchan_terminate_engine_owned_descriptors(struct virt_dma_chan *vc,
+		struct virt_dma_desc *retained, struct list_head *head)
+{
+	lockdep_assert_held(&vc->lock);
+
+	vc->cyclic = NULL;
+	list_splice_tail_init(&vc->desc_submitted, head);
+	list_splice_tail_init(&vc->desc_issued, head);
+	list_splice_tail_init(&vc->desc_completed, head);
+	if (retained)
+		list_move_tail(&retained->node, &vc->desc_terminated);
+}
+
 /**
  * vchan_next_desc - peek at the next descriptor to be processed
  * @vc: virtual channel to obtain descriptor from
@@ -232,7 +258,7 @@ static inline const char *vchan_chan_name(struct virt_dma_chan *vc)
  * Makes sure that all scheduled or active callbacks have finished running. For
  * proper operation the caller has to ensure that no new callbacks are scheduled
  * after the invocation of this function started.
- * Free up the terminated cyclic descriptor to prevent memory leakage.
+ * Free or recycle terminated descriptors after their callbacks have drained.
  */
 static inline void vchan_synchronize(struct virt_dma_chan *vc)
 {

-- 
2.53.0

