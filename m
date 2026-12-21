Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854837;
	b=29gI6Dvrkd5yWwyqkPe+tmhR2ZwR+IqaTL1d6ywkYyt1xHGs7HHXGNyQswH35CCpyyIw
	 2N2sXDbBKSXro16Riove/qHsaTGJHiFNP3T0U1+vJLEXY+au78KBR2oy+0cjJ2dzN/VUV
	 kxg0TW3PikA5tT0mfVG3HK+kHu/9r6ebxupxPrKAyif4Jc9kC4wr4YqcxW09fm28MpMF+
	 Yj7h99PrPtLlLAQYZmKy5ANBpE055kCXpt5jpMJN32ZE+KFbsMVu6fz0oYPRl8JArGVpP
	 qX1QrfFpr6KNEXQCwAQfpvKJcyi9vGt2mYv0fQ0LhDbEBBxKnM3Z+bNxoSstVyQbY1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ynb4SW8WhTDc94Ni+5QRHYOyHtZObMyznZ5x0ZZYoaE=;
	b=rOY9RRxs+zQXLCZVEQkZ+iJgwHjSScyDqV3wFGKRh1v1gF9lHhlHaVHSle3/f8jNuGeW
	 lo+aVgV/FTuU/Wp2DSJHNJYyG0JzcBa8e6vxiRXYaOkX0aJ23fZY7zQirsIZosLsocwM/
	 BKMP8+rEusapvBx4K3bC0N3feV5na68bqZYa2CoLQGhu56U06aJMREkmlhIyffYIOA+uW
	 C+RrfQe5pTcPoYhgM0R1LibiJwZRmSTpagaA+mw1iid2RPBoNg2R+4J8zNkGdvW9DdAJB
	 3Rpvo1C45T1gywTMeKWI0VVLVjnh/ujkcCQlCt0cEqUhnrYex3C4uwtUs6mR1JJt2JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAdkxO4p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XaoPzZ+z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324AE606A333
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324AE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAdkxO4p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XaoPzZ+z
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV90a1036785
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:07:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ynb4SW8WhTDc94Ni+5QRHYOyHtZObMyznZ5x0ZZYoaE=; b=KAdkxO4pXHGvk1a3
	KvB6axpdv8x/4F0B887SlRXou24P5UZrWMumhJsM41UEDpujcE8lf2+3seMc2ETF
	doND/We6qAMP+y4q8sWZebX/zXlL3g54pEfDHnNn7wAdnlgg7IemVosTB5h4+1eC
	znU4Xf6okPoMdupXKhCK73hA/0oZ+lL8KJYHZZIpmRBNKa1dlo6pAzjgROwuTZWE
	s992mBvPQoiTXjMBKRufIstAGgB89V2q1eas21mpV7NTmcXnuV5c5ytp/HoyBcMp
	uwv88KzuTn7pzsZBZmxXiJmpnGQBGTpB5z+F4lWry+6TJrIT5XjjHYIfzWLioAwd
	IrBOyA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rh3wv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 12:07:16 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f55dc6138cso595625ad.0
        for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 04:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854836; x=1798459636; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ynb4SW8WhTDc94Ni+5QRHYOyHtZObMyznZ5x0ZZYoaE=;
        b=XaoPzZ+zNhlRkgqe+r6FI+a7Drm3+Uky9HucOA4z+0hUSfqemvb+ZG3Llx+tGQYUAM
         qVnrB+inFOQB1S+dOzebt5W0LzH3/R+PXU0n4DsCeGGwm3Y5aE9XaL6JmCDy1yXkBm4W
         odckjRrx8O95PlEvxmqOozRO6Ow55Jhq1MbE2y59DxaaK9U9AQF8Y6kpo/BuPVSC4jEW
         wM75P5Y7mL7UBNcNepTauLxW7H7ODxL0PUMxsjIFkbuxcryyJX83ueSiHvLqMWta15BI
         XAO7bWvVoTtLxjuQVI7XMCCJFU7Kjd/zPAvfXYe0BQyTOXPGOo2x3Ypi3+0jazhb3pU5
         UxpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854836; x=1798459636;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynb4SW8WhTDc94Ni+5QRHYOyHtZObMyznZ5x0ZZYoaE=;
        b=aHWWGnnjWa1bntnHSFpCKBhJcHSJFpKngS7nxsKHA5hmcUQRwXZEs1pclAYAZpxaeY
         2UL+eNzHt5n/WFh3mYfpPASJ0y6AtMebrFLFSz5Fdo8jmbNybMcEIgHbvVpCpBH/T49L
         jZ14vUh6Cbpv6IIPG/Q+n9E9sIwXthQTCHEjP2txu0CdHvKRUV3Biw9DR58fq4VukjkB
         SH/slgsXPW9ExNngEs+AYdNxa5+N6KMT2Z1jO3NZqGvYbuqNHxjzjpOFbgUWsdhqOpeu
         uDH1GBqtC1I4GWq/FNgQ5zoxSdATHCNfeJDSftklYLTCRp0Bnhyg8wDjMmWUhlJo+jT7
         Cp7w==
X-Forwarded-Encrypted: i=1; AL+hErF/UUEWMHCNu2TXprcBTFYAQS0bFHTmn9TzX7F7irZKcZN4NMCM+VcvexS+XNuSBd7GAd94AYRYpk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVZN+/pENP1uEiVmh5v49A2pFzJ5TIXDKigXZx1CIBdbfc60mP
	MpQMkpP8awKerxxizE8xpLXdQDfiN5AtEnDnOX2GHyq+5IB/Q73P5W2SwYoUXxaR6/wDrUN98v6
	lCrDZ3sN1WoXe/ir+wc/4erg2c2PUJcbCZVPETupvfrTohexG7D/vXMJ5VtdFkXI=
X-Gm-Gg: AZFdTZdQF31kW13loT3nvJm52QCJ63Ssq4/RVljQlXyRwzS9GRoqrTT1YIreAnU1iFm
	OhLqutby/ttVfhXNcLaQ44yU8GBNoL4VdWK/XE3JvnnvcKX9h0QzSFcc7zYRa4MV2l5ccKcQON1
	jfujvWtInqD5OLqyDwjAK13V5QkrLNfjYmHVJ6jKALsQ7xID64bbPZBE61VREmpgUlQybfxOHL6
	H2FJ3EbE3ewyiS5B7OUHsbbBB7K66N7/1QEQKSQkUTYmtetIzpP9OUFdI55pazNDYXEKpHMJQzf
	KmgV1eDHfhxQBz65OMyyzPUq67JLocYXJ7X4TLPtX7uNWdPJa1yn/+5CReFJQh2Rye1wtCaezoF
	83T/7N3efGHrck1GyaqzpI4kHYZiMXL++7tAA7HMJm1OKSR9GdJcbVcCnep9JzW6tJtlseaJ/WE
	6G+jpmWfKYDKGa5xtVNgaqyjnp0Z6qzOx+Gq9m5RcZmUZO6AWd97EQ35QH
X-Received: by 2002:a17:903:3d05:b0:2f1:7ba9:17f5 with SMTP id d9443c01a7336-2f58cfd7f9fmr41677165ad.40.1797854835648;
        Mon, 21 Dec 2026 04:07:15 -0800 (PST)
X-Received: by 2002:a17:903:3d05:b0:2f1:7ba9:17f5 with SMTP id d9443c01a7336-2f58cfd7f9fmr41676975ad.40.1797854835171;
        Mon, 21 Dec 2026 04:07:15 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52a056sm44711935ad.69.2026.12.21.04.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:07:14 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:06:31 +0800
Subject: [PATCH v4 6/9] crypto: qce: Isolate the CCM DMA result buffer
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
Message-Id: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-6-86b03b18ed33@oss.qualcomm.com>
References: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
In-Reply-To: <20261221-codex-qce-dma-bounds-upstream-20261201-v4-0-86b03b18ed33@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Frank Li <Frank.li@oss.nxp.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854806; l=2132;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=xVJIrGgG2wu+5d23Wjg6serU918qUVQ+IPSTUyxnMCY=;
 b=4AeRBlvfsYUOkSr3UoJJ5Fw/Spc08fgNksHtMZs+ahDKEW7k8nTc7h+AHQGexu7nl4te9jdni
 fb+aF42I6fYDYmmBHvMejU6ajJ7iQrSBleMyHAGNw1tlYmf47Hcjbl8
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXzw+0/MliRuc1
 mjh6AJRJ2miVZcBqxoWq9vdfIDCFtfOIavpgAwle6+IpFSbjkY8b9Txp1JT+hOYW7lVau98gf2m
 9XZl1GlUbUNncrMwNzeSBaBo1fWpNyd6F695UFminjrXG07oOnlJR58RaTFY5ZXeWl7+SZkzaLa
 99l2+5/w8ymUYBJ1Xl2057LhCU9Cx7r+iKFdaBj0kMkUO+QaKvT+NJj8sdVoLZ0EcUp55jxrnzK
 Hf8b4cGaJpfK3eWm3CIRI6HXECrI5lltQh7P9iGZoGEJqZXDI8DUqtxGccywdhHcN6QOuNRIR3E
 9WaOf3/ObBhQGvp9bzfai+8VCVJOEEOEVVE7rFIfcC0JXpA+Krlc+wy18WGr4lZgPFWsxWjEHYs
 ERYowg3GzNVv58W/zJJYtefP4i2rRGtarFbZv1o2wUMvQOFj4g2pCHcKr1iM1eAeICubzZj7eUB
 eu/2vNZ8BOxT/SsbXhA==
X-Proofpoint-GUID: xAGXAmKHDcZeFml6JQe9vZ2yf0w2vR9v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX0CcI8duHbHsi
 jaD28xRK6GfcHWwrpNQYxku8+8YymjMVFPMoEjxd9N7Frs8ovZ7bikZp2TT3Q82MgB0jFs3jikD
 Wrttoh9rRpTCaE1F5Kv1LDxrP/XqJe0=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b291674 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=sQ2qbsQCnxAAp2Oy2Q8A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: xAGXAmKHDcZeFml6JQe9vZ2yf0w2vR9v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210030

The CCM result buffer is embedded in the request context without
cache-line isolation. CPU writes to adjacent fields while the device
owns the buffer can dirty a shared boundary line. DMA unmapping on a
non-coherent system can then overwrite the device-written tag with
stale CPU bytes.

Align the buffer to CRYPTO_DMA_ALIGN and pad its storage so adjacent
fields cannot share its cache lines. This only changes the storage
layout, not the DMA lengths. A later patch adjusts the CCM decrypt
result length.

The preceding bounded-input candidate produced corrupted leading tag
bytes on QCS9100. Cache-line isolation resolved that failure in clean
QCS9100 and Kaanapali full-selftest runs. Place the isolation before the
AEAD change that writes input-view metadata after mapping the result.

Fixes: 9363efb4181c ("crypto: qce - Add support for AEAD algorithms")
Link: https://lore.kernel.org/all/sashiko-outbox-259611@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-259665@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-269747@kernel.org/

Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

---
Changes in v4:
- Describe unchanged DMA lengths at this point in the series.
- Add Fixes for the original unisolated CCM DMA storage.
Changes in v3:
- New patch: isolate the CCM DMA result before AEAD metadata updates.
---
 drivers/crypto/qce/aead.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/qce/aead.h b/drivers/crypto/qce/aead.h
index efb8477cc088712fe73bf7e700c206b6b9bee8ae..5e923db889b2f8bf625285b4c29af1bdd1724738 100644
--- a/drivers/crypto/qce/aead.h
+++ b/drivers/crypto/qce/aead.h
@@ -39,7 +39,9 @@ struct qce_aead_reqctx {
 	unsigned int assoclen;
 	unsigned char *adata;
 	u8 ccm_nonce[QCE_MAX_NONCE];
-	u8 ccmresult_buf[QCE_BAM_BURST_SIZE];
+	/* Keep CPU-written fields out of the CCM result cache lines. */
+	u8 ccmresult_buf[ALIGN(QCE_BAM_BURST_SIZE, CRYPTO_DMA_ALIGN)]
+		__aligned(CRYPTO_DMA_ALIGN);
 	u8 ccm_rfc4309_iv[QCE_MAX_IV_SIZE];
 	struct aead_request fallback_req;
 };

-- 
2.43.0

