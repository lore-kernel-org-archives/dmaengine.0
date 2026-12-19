Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665001;
	b=AfQVtR+uZyaj5XT3poNE3xNcbQ3xGFcYLL2+T/1zqvSAuCsgTSX7AB2d6isYdFKA427e
	 kSrj+l0BjqTBpMdnmKxMJqp9yhs53PG0ZrNU+P+I1MwXvRSmSUzPXGfnPjoGIA8laSP3S
	 Z5Ry+aRSt3p07rVbjabVJUeITFtItcAGYOcQedb/wd+CG0R3PoRFjrvcSnhrgK74B8QKw
	 wunpFCqXWmkXzcmyphk4HQEPj2GbqRJ8CULG2ZdkHj++5gGzt3738vVrc9kHuF3LlTGup
	 i0GQg376Oo6j0l+pK0sB1Rf7aBZc1PEg6NOsjKa6d1iuqVY1wgwvvSbc9pPCdKQtqkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=lLLwmqig47+2bjk+/A9/6r46J/LvgAnQAQqxfvMKCeIphQyopbiiKLls7ta4whIGWCLe
	 rRhm7USntaJUwMtlXu2/JdhHhWKjEZ8i9YauHUiaXtxy/XhgTBCwVpuAAzbYgB3Ue/3mx
	 D7d7Z6SnScgZ8KLeDtRPK+EjiDXIpWwM47zUAzc4CilisJGT5i1Va530715yD/ODiEugx
	 hHTRtHNXEcjv8U1eeBlpvf2NK68tlFfTJTjROSW3x3oa1KtUta1TUBtQlglzr1wDnueWL
	 HlOqb8MMfLOpaXywUVRSH0u6QEBvZyGzhTSHPhDEgNYZlXlctpTDst1N8DMYCEWVuGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BBbBc/vO";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53746606A685
	for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 07:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53746606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBbBc/vO
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-702fd86d674so2436844eaf.2
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 23:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665000; x=1798269800; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=BBbBc/vOFRmMamoe3EFI5G0LR8qSgQTFDrOYyLFFVWyYWXhzqy0xhfU5+CWQhuXzmD
         Wpe8vLSLuNrs+215nBQHtgvIECvIxL1fPHMNNd84A2orKMMAjCNA1Y0PftvP058pJ38S
         qF4d5ov+8HJTfiIFe5jmDuM84CE2MY0ctiblSb2xcZTuu3+wgWaDk3G1uP1ijkT+ZQo9
         064j9m8pnchvMQhEqW3Pwz3oprx9sY0Z/SaTvny/S9LyvNHSc6KnhHyAveUwgqDT4pBV
         KLGybXdUQyxGUNMW5cSnS5bll+XFTaG4pHY2TjU39x8Wrg/vyiS5NFe8fkFROik4TED0
         jHeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665000; x=1798269800;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=bxtmMVqK4HZCRwgc1X9f0i6gqO3f54MqB6TNX7SVbt7xG+Wptrpj0aR3bqvPxY/mq7
         QWDSdJpytQfWlaJs+dUZ6qTDrC2URPynPhuTh4TLlHgf+KOGng1VpLRDpvQVKvGLRdts
         3GKNQlFLNpUI18d9a7Y2OUt7VUzxmpV3wgYLH7PG3U98gLlkQmijGYUM3/sCBQWQLt17
         7xTrClVtWhBHOXYOG3J6n8cLve8NJqkwPZQMEAU9B1BWWyS+0e3FLjWoTiLnts96FBK0
         ogQK1qJiCmrgDVgCNttpLfHTX3gb0kJ++/+VDc8PMO3fnE/B9K2kLupQU59Yp4I3B64G
         cfPg==
X-Gm-Message-State: AB4q+uEKbReHxrgd/z6W0llDNh5OVtU7tT1M+eev9XU3C7my2R9wQKxr
	+g+vSgtKL8g2QV4sADXx1vxDgQbRDXt11DkERPU4pTTtX9vix/OglNt/
X-Gm-Gg: AZFdTZeK1SmrBM6f48YA2NPrCZQil6ps3PtCt/eJ46I7DnbaUepVtZgjaNzlN/EvvZj
	nfBsN0Te3qwl/FJg/Ywlb5set7mjKVCIcbCvjXsK45BY0DSgfufZN4xCoqgmggOBXnHRA/w2oMM
	of/Bus3EDLrE95CvHBikn6vrUweIXZ/m1AQipLyX5K6yNxrnOFieeNlkrGZ8McJlb6cu8ml4aVv
	Cb9aZsyBw1pUImr8SIZqV1jLGJf4hIS2fOw3ZSVglP8emgbkLZMjySS4pI+hx2ePc2I8BSSp2Dl
	JSFv+6nxrvrKLg6JGZwAmyyNqVGNypv999WAHU6JXf/NaHEZ11LVtbHmRcQ16N831mprBCbGhOu
	Ynw7BsmgV5nn3A8W8Z0V68Okj361J1/8eLVkdp0PD43Uxso+0bhWYXtYMtgUNrdAYF4B98k5s6h
	g/AI8Fe9zjP83nLjTc18thxH9YBnJ6lML8KRNJyHiurPzzAeNIRRXE1EX52b7aHzGQ8ekbGGc5x
	bmy6tvZg6PSEHjkHVJu+u2CvurQa620QXXuK18oHnZpe1/fW9pvJajr7UCcMDjJR4clKUlSnxg2
	LoLOOZf55GOrZyINfC3ZHszMS/oDx5dUrXk73Gyhs3XOL2o77Wzww9HJ4KcI2UYjEy1DUZ68f4E
	VHUi5qZgiQILdHKoLaoufgUqUW9NedOB/pzwThSOlzOPsv8Ew96OdQmItgVE2A1YeC7YOIBtghX
	173cIDyciVQw924NRD51tvkqIkxD93hEiBaWurF/nzOsfr+65TJdxqh2a6dCVydrZ7hC1krVKtc
	Pc=
X-Received: by 2002:a05:6820:1382:b0:71d:fb1f:be3f with SMTP id 006d021491bc7-72eca5584e3mr452873eaf.79.1797665000334;
        Fri, 18 Dec 2026 23:23:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:08 -0700
Subject: [PATCH v5 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-3-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a second transfer is queued on a virtual channel, querying its
residue can include the remaining byte count of the transfer already
running on the physical channel. That hardware count does not belong to
the queued cookie, so the reported residue can be wrong. The physical
channel pointer is also sampled before taking the virtual channel lock,
racing with completion and termination.

Read the physical channel pointer under the virtual channel lock and
use its byte count only when the queried descriptor's first promise is
the promise currently running. A queued descriptor then reports its
full remaining length.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 776b3951ea1c..94f17ad15ba6 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -1047,7 +1047,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	struct virt_dma_desc *vd;
@@ -1075,7 +1075,8 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	 */
 	promise = list_first_entry_or_null(&contract->demands,
 					   struct sun4i_dma_promise, list);
-	if (promise && pchan) {
+	pchan = vchan->pchan;
+	if (promise && pchan && promise == vchan->processing) {
 		bytes -= promise->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);

-- 
2.53.0

