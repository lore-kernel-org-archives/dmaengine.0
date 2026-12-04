Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359996;
	b=AIEuYxh45EXORjmVaWIrq51f+IcwQKGneit0PLfR7yg6Je//xuwKmBJYipoxXO8CP53J
	 ffAN+O7bCEIbhfl3Vl298+5xup9ROruT+j4U0raj+LIObOUaCj/ol9xHHX/gzsFL/blRa
	 gDdpDOJnqIU79VB3On4rVq3/nDNG+J6jaeMiswzdyh7O9M4HGf1j5WBrrSg26VyScGBvs
	 /gjv0iNlBOlJ0mgKqVeae2f1JFnXLBG6LaEn8JRUZxdVBuRNSNO0cnLDI1KEN+ipezwH+
	 /SmSjAwmT4nEpexmsT5HEvK3saDYw52yh0HLmSLGsug1g57g4Dcho+XVwdfD6lc8InA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359996;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KqUKNUAHzvxEI16l2XT36A177lYpXpi2HI7R0X9rYx4=;
	b=xWs2n1caX+ya2RpAyGT5cvjCYgGqjZ63je9x6d6ZHbPeNHICivo0TFQl9qzab4FJmaXv
	 XyqN1fQRKCVlJZNjCYToKRRZmgYdKwY35ARf9g3gRCbtiM7GonkuD/Pgvm5ppds8G1xCm
	 G9WBYmutsJcx+PdxZ0Q5q82N0ynAnXQSMWaJ0mLNMwPaahFhrU8ZHUm6zaJxuriqHfzfu
	 kb6Qk5lO8D4tTdX0jtUGO72ilVl7+1FXrXi3StjchXd5+p8wEXT4aa1N8QVRih8ONoct3
	 liM1InO8UjFDKZuYH7p9Px8QIDNxjX3Uwc+vqxHnphTfnJWVRqH8ivldCPFgqq/Fswg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fBzIQSZD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RnESgpxO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA1F606A330
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 04:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DA1F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fBzIQSZD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RnESgpxO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40k9ZW1488491
	for <dmaengine@vger.kernel.org>; Fri, 4 Dec 2026 04:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KqUKNUAHzvxEI16l2XT36A
	177lYpXpi2HI7R0X9rYx4=; b=fBzIQSZDTqGmRfZPMTfxGDU4LZCV7VLIkzRwgd
	D06utinbw9t4MYpJKu0kKUkepwiCOkMgS8gENrIFfe2x4U6zeqEMryJZr55kRaPl
	inzKxqEjf8QNpHpakbL9NpzbAJMFU5JPNvP4OIFu/mKVk0hFSHYNBBBT2u8aYQyA
	udqMhjyjA0eL1Hf9hzOp8jTKplMexwlO+tb43VKq8jT1q2KA/81tJJry4gt1S8Mt
	yaIADu9hEkUmjn7OUYP9gnmB9qQ2GXd0DIOVW3ekpJBqdC7yst7khT6gGBkaeq4+
	GIn9plLuGy8HYbyUGJ9/vRwq92XSgWZjNdBH2DBMykRbKQUw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20shc6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Fri, 04 Dec 2026 04:53:14 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f14314e32eso4118415ad.1
        for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 20:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796359992; x=1796964792; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KqUKNUAHzvxEI16l2XT36A177lYpXpi2HI7R0X9rYx4=;
        b=RnESgpxOdPhrapTGWKFtCQ4xy4UNewfvjB0tMHfNPWPDn3ym2CvoVugyr2r5qHSRM4
         BaUVQ7UwhUYjT+Lv4JCZ6iIlOYCZAo6WkaX+uRCKUFCIton/cBrgCpwxLncZO8UvufBc
         p5J6rJZgpYOE36W/AVIZAkyVf39VzAGy0Gk3NGnc6vyl56D+BANQMatiP9vTETBrGD/1
         Fjb6dfmYx5opvAydfEqg10nTsuIxbKeSBJiQX+GRvlYtiFAv/GEUrOpkfBTC93QnqOTe
         tp6sUivpvzhj/QlasHd1XSnnAkncPa6qjq/t2PLoSoY3qG6s9HG2IulxSa7L1aM+mkEY
         A0mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796359992; x=1796964792;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KqUKNUAHzvxEI16l2XT36A177lYpXpi2HI7R0X9rYx4=;
        b=zLbMBLL7dTYLaEYm+y8u/LgTy991J70/yNCufsqS1pea8ZmQyPUDi+FG5EtCM0lC8A
         nab/N/xaiGkdxXYKmvYxoXD3I/fHzOmNKTkqLlEPQZOk3oh26XQMnDVmYo9gCZLg+GD9
         f3oTW+h+63RX+5ufEIiMLGluNU5EUmYbLXSGL5jg+orMwzLeYxN5gub+JZbadA4peE1q
         1XwyyyT0+EbLrE3iClxsyU6kLf5l4s1JeKe4mlUr4hhmIf8CJwTECGldW7lfLiy+GkI+
         7Mx5u9QikfVTuTWETLv0bchRM2QoGu8wzTxPSpNt09JGS090Etp47rIa4rd5Hu3ZA01Q
         Rl9Q==
X-Forwarded-Encrypted: i=1; AL+hErFgUfe43lU1qFWi4ZJ9Q667jN3+6j6mUdvvGZecdUPMOM2f/+XYWSlLT9mBgyI9/Y3OXs5PN3v6oQc=@vger.kernel.org
X-Gm-Message-State: APuU4Z98zTLqHnVHZrbNYenLM7t0BQYVs0hOXqeIRQ1yWDuFu96v1nu2
	DA/1EVrcsaaNFWS9itnTsatL3yEJA2T6jxZxb1K6B6DdW7gDKqpRk9QjajeMQTF58T1LsW89Njr
	jvYqZn2Yc0nMsH/cqeaxVupikcgebdtHML6aOh+Us0azmAH67Ra52Tn+a/f+sxH8=
X-Gm-Gg: AZFdTZcUq1mNgDESAw3bG2TUE8Zm76RwLjP3nGZBCgwpXrje4NKHAhyY22aAw/JzzLR
	NNrRam/JVlT62Rrh+C3/U8UckWvhotJdm6mriPwIbmwyEX4nXi0SSuXj183il7mw8Y7Fw/vWawK
	ZdEU4FFtxfDOhIgsIR0G8A3sx3hklR0cEbWZW+j7SQAoBxR1fmv+xCLhN6v3PlJs5utESm0Eq3J
	EOmuwMW2O3K7RHVHqt4whqrnI1gCscp5O7Itq3KKEEXImunWNrsVckzcfWz9Zq5GjB0t+wusLHs
	FeudGepmYNuXECrlHD6x/o6CjxycwjdI1DzM1rhqPeFD8lLUD81tjc64fKcIAzcP/8hb3Seylnw
	6ddbbmuc5vTTqhI6YJahUTJwlFptxOuxmAIEPpFcZMkQ5AhEEc3Vdvrv0/MWWjhBEJGdxX+bTfd
	p9dAkZHS/p
X-Received: by 2002:a17:903:22c2:b0:2ef:e864:e102 with SMTP id d9443c01a7336-2f1b9ec75dfmr8379945ad.6.1796359992254;
        Thu, 03 Dec 2026 20:53:12 -0800 (PST)
X-Received: by 2002:a17:903:22c2:b0:2ef:e864:e102 with SMTP id d9443c01a7336-2f1b9ec75dfmr8379795ad.6.1796359991761;
        Thu, 03 Dec 2026 20:53:11 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e40sm4388895ad.23.2026.12.03.20.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:53:11 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 10:23:03 +0530
Subject: [PATCH v4] dt-bindings: dma: qcom,bam-dma: Allow memory-region
 property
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
Message-Id: <20261204-qcom-bam-dma-vmid-ext-v4-1-9498ec8cac8d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAC5HEmsC/4XNyw6CMBAF0F8hXTumD2rBlf9hXPQxaBMLQrHBE
 P7d6kI3EjeT3MmdMzOJOHiMZF/MZMDko+/aHMpNQexFt2cE73ImnPIdVayE3nYBjA7ggoYUvAO
 cRqi0ME5YaSlFkm9vAzZ+ervHU84XH8dueLzfJPba/hMTAwoWm0pZqYxy9tDFuO3v+prrYZsHe
 cGJf7Ga0zWMA4PSGdM0FKWy1QomPhijnK1hImO8roWUWDknzA9sWZYnZkQ+ElsBAAA=
X-Change-ID: 20260714-qcom-bam-dma-vmid-ext-8a3bd3c5c00e
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796359987; l=2670;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=PrsP40dz78s2UZfZjho/tUmUmwm4aPmoIjo8IY41Rn4=;
 b=CmBi2GcMY4orTWrW8UMEvl2wNVIlHl7XyoRhpOt+m4LR3dbqrdA0hXDEdHwxr1KzsLcMlQ1FN
 nA8KEAaoCQvB3qYWTWy8VomgapLdPljSFVmJMy9L00OHQHSATo9bAtC
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Authority-Analysis: v=2.4 cv=YYIodARf c=1 sm=1 tr=0 ts=6b12473a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_tQzNdYRXts5BJOlV6YA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: 8fdEc-PVzJzQF7tGnwDxlPgM_WXm2URh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAxOSBTYWx0ZWRfXzy1L41V1QHRk
 EfuC/RzL0aFoCMLqrvgB8UX3/1L7GO+P+IjXupBycVJlMCz3Q4UDVl5eFvGIcGPr8R85qZq53MU
 EZ1pI0plWCyXw6I3uXhedYRUVR947Nc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAxOSBTYWx0ZWRfX6rH7ct3/Pii8
 /AOpX+wsMfxokZDNj11aVBNPYv6yPHgxDyxz5bYHPhjICpfx8W/NqGbO7liaiAs/VRDVIv51ZLe
 kZJ5VmriPoPGujoM87GBo13JTMS5qBribmuGUGBoMVaEd5ZUrmvTPIJ5Qg03gjsObwaLqhsmTCD
 FeUlO49MGx9D0Zrz/lvdTt3cJGnOh/hM2MlW2uYaPotgerD4beGwasIRPyrnI33EAnzToLe2mPU
 vO6ChzhzQiIj2gX72BX4CgXAYcnwBAMnvkSlyWGDzVVEEPKfF77i9rY5yMrOz/kUKBHR6WVABKY
 iziOaZrRSonwT394p9hzXx4N/2gD7WFVgH+GwxHjHKYjJn7MnsQoGPXGnYvG4YQIBXFgfqRsd55
 Et1DfmQYrzupX4niRjPgY2K6GCNtGOCOr0Ka/gc+6VZzLsQPz+r1GgGFmC/4z8UgWnDehuD7355
 oLzjtMlxgWcDLmUbwig==
X-Proofpoint-ORIG-GUID: 8fdEc-PVzJzQF7tGnwDxlPgM_WXm2URh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 lowpriorityscore=0 spamscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040019

Some Qualcomm SoCs, such as Shikra, run the modem in a separate security
domain, preventing it from accessing BAM descriptor FIFOs allocated from
arbitrary host memory.

Add an optional memory-region property to constrain DMA allocations made
by the BAM DMA controller to a restricted DMA pool. The pool is allocated
dynamically by the kernel, so it is referenced through memory-region
rather than described with dma-ranges. Access permissions for the remote
execution environment are managed separately.

Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
Changes in v4:
- Explain in the commit message why memory-region is used instead of
  dma-ranges (Rob)
- Link to v3: https://lore.kernel.org/r/20261021-qcom-bam-dma-vmid-ext-v3-1-299355e8dd3b@oss.qualcomm.com

Changes in v3:
- Drop the example changes (Krzysztof)
- Link to v2: https://lore.kernel.org/r/20260920-qcom-bam-dma-vmid-ext-v2-1-4dbbff0e57c8@oss.qualcomm.com

Changes in v2:
- Replace the qcom,vmid property and BAM DMA driver SCM assignment with
  the standard memory-region restricted DMA pool mechanism.
- Rely on generic DMA handling to constrain descriptor FIFO allocations
  to the restricted pool.
- Drop the Shikra-specific BAM compatible and all BAM DMA driver changes.
- Drop Rob's Reviewed-by, as the binding was substantially redesigned.
- Link to v1: https://lore.kernel.org/r/20260714-qcom-bam-dma-vmid-ext-v1-0-cef87c57b7dc@oss.qualcomm.com
---
 Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml b/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml
index e72adc172af102d8f400044ea0dc32db6b2365be..b7b348bf6ae2feba32ecaf17ca8696817a1ada4a 100644
--- a/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml
+++ b/Documentation/devicetree/bindings/dma/qcom,bam-dma.yaml
@@ -50,6 +50,13 @@ properties:
     minItems: 1
     maxItems: 7
 
+  memory-region:
+    maxItems: 1
+    description:
+      Phandle to a reserved-memory node compatible with restricted-dma-pool.
+      The BAM DMA controller uses the pool for DMA allocations, including
+      channel descriptor FIFOs.
+
   num-channels:
     $ref: /schemas/types.yaml#/definitions/uint32
     description:

---
base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
change-id: 20260714-qcom-bam-dma-vmid-ext-8a3bd3c5c00e

Best regards,
-- 
Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>

