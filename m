Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956073;
	b=hQuD0R8wVP5KvPvEYrgBTbRE8laGDTKaxAlsxrQo4Ikr1SAeLoDnrmMfQcf8sPiVojBA
	 EqwHpht+kaZPsrPQLxDdvJRTEeLhxx2uvq3GyxUerA8cePUMry8r/6zyN2TaNcy0ZlUG+
	 2yvhZu1GbfNPRY26ADk4EDui8YOoP+50Z1bptOVdOVtRINP8PE/BWPKy9VHiUH5aL5flu
	 MNfFj5PXy1ONoYf0DcacyiAlra26dwx6TjAtsx559ylQUiq4VXo8Kq0WQF1uPfWKhHobg
	 4CEJTnD0fOH18LlQ1fHcFhgdvmmRSD+ASYX6aScD+88X6HjfC0dgFogDm23ZMkLBN7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1Id+FhtSD+g8i5WGLI2I72s3HNECAzFwUlDjC75PQUc=;
	b=SFMVYdquEB9EKnYab169a/MtmEN3ulZS3VBiUPMi3Izow3Ib6V/IoKhQqm7pV5fbZK0s
	 CP5skuzC8/NRto7EePxowcCot1lDNfhzfAFg9mOhNJ85HfmGXRtFAq1+XSUgPLw0COhD0
	 OSlSfN1khC390+CyjiCoc4vIklDyiunRZBaqZxua6ENeftOUTHaTKr2XZcltVVAm08AvK
	 XljfjZ840idRCVCeHwKLpJzFKYGOtra+YWbC2MNZN+v2PAJXyLkKLi3z/YkmuTeNBMv1W
	 3u9kJxMLTTpvSAk8N6Fov/CRcUUH7peFUx8me5L9+tdaH11/hiEc1eN0gdPGstB8IOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NovjMfiA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iurpc6jc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D14606A31C
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D14606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NovjMfiA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iurpc6jc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAMD4c3178521
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Id+FhtSD+g8i5WGLI2I72s3HNECAzFwUlDjC75PQUc=; b=NovjMfiAept4Qjcb
	YDbqjKM1EFoF2k58aAxU07Sr0hl+8G3yQcyMqQu6u/AIfdwTtOxPFyid9HuCINWS
	QHn4ODVfv5OKf1HWnkD2UVf2KNMe3KSKlnDiJP8LY9ffeK53FRxRA1NzqK94SjDO
	G1qIUZG0G8VMV1F5G18K6nrDbuQ3XELHxugUnGD7hbOzYSqTxYN9hxSs+Y2QNjAH
	182j+UYXyIwIBEnag+dHAdFr4i/9gWWkHkZPXMN9r1fugXFyrTqK+U/IvyQVpWlO
	jc3DMkHalTIFvJacVhe7ly8RY5kQBUXHEVDLvy/jXZmkH25KK22Xk5GLf1P92vm5
	vL96BQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7aw8d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:12 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67c58f18a42so16071042d50.3
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 04:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956071; x=1796560871; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Id+FhtSD+g8i5WGLI2I72s3HNECAzFwUlDjC75PQUc=;
        b=Iurpc6jcTuFfl1bcnsipOuAOVBxpoHkC/Bd6gvIrPt95UzRrE6Os/atjlEg50Sk81i
         rAvwhVIIzC0mDXPuVcq+uMt2IcwVHnKHr6q9a4eUM8t6TYDudoQ67KRbJohPXsj3mNdd
         KonkW0+izLMGF7sQqaXlwALIxEeOo2Jqp5QljXFvQyRCTkb6v20LKrIDAN9fWcuQ60bI
         HrBcv/eAIDheHtQGIQXRlGB9dbKHfJr1Y7k9zHG2IbdYHkTvp4y0YTwImcp63F5BNHdR
         40CI9ZM3/+12ocBdGGdWWxtFZzb2QtMyptBpBObupKBl0tL3buNzYiSDYitMDURoCBDo
         yhAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956071; x=1796560871;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Id+FhtSD+g8i5WGLI2I72s3HNECAzFwUlDjC75PQUc=;
        b=vHJZxMheyVVdLM0kDfGjFxyc27a1F4tffb65EkyqmArVBOqfqjmGSJ68PjdyM08gBW
         Us33SJtQk2gw3yujF/EXu1wDZ2lbutEGoKQzat0komweJFZ4+iy+sl1SE+uKQTcQlLqs
         0Wb70tDruVLEfDcnOiSFYgzEczlfzIoMNSOXAniyE1ZbO/5aP1FnJebql2um1CzLXT0S
         OiS8MdkB87G1Lx75XAMSsMKoqvHDmn0bQEj9TO2KlFrwH+IP7ZccAHTZHIKAX5H1W8Zx
         jZgVQhoQJHBde9iJFO/ybNfHmC/PtZvP0L2AJi7RlXRwbjIhKNpYnb5z3ag00uqeNcyc
         7Hvw==
X-Forwarded-Encrypted: i=1; AL+hErFlbZofyJZ7Lw/QYbYTNhs9V9oFx7OIr44pnEAk8fpSMuYYo0vGUj1GO5PgZo6gon4LhHGxowqpctw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RTfkrWq6BxiOacdpOOw9AjYWKxSyiwuejqzK1Y8EX4WAybsro
	GnT7YroQhJXdWY2TPdVDS5fcZmmTupZDvywGTzPZiA8moZ++OZli9ghrv9UFoq289lo1nR4HwZl
	RrSdZQm5yiiOqkSoQQ2poTInJ98TmFTLDzWDYJG0/adRlwDyZrVsm5lnEwfvi6oA=
X-Gm-Gg: AZFdTZcrDzoCh/86ZsRey2c+Z8Qc19NEbs/AU8203rXs2J2Fp6q0ZjXuxJmOpOtmvmx
	xHsqk71BEwB0ahToR1sIbrbPykkZoY1o4wvkqRHKZg3gH78g2u6EyOzLv5Qm89tQTNoRnNppyud
	/QiI+HVIGM6W1z8UB7Wcci3klbBfBJt7ca9I6f1IG8G9T0t4Fdmw4nn+/PfzHme6gD/Piw5IY+X
	Qf/J6mAe3z7jUIQ5D4vb1xOyWwS2m3vD1qxYlnt9fiKLUeA1ay8CAGctQ4iAxtIPpxIFXBPTEXE
	eLtDHsS0h6JuDvg87MsjzZNZHUK1C5ipfvr9cW/LKOkUe0meLN3FghAMvu2ehgLe8csZw4dnvas
	zgrK0/rnJBhQVbhQ6xnoDO4acmarFqzuPchBb1dnYmey4qZTXDXFo6I7VWYwgwJ14B2XWaKRj2Y
	rSE74A0lvvUg==
X-Received: by 2002:a05:690e:1512:b0:67d:eb6d:7451 with SMTP id 956f58d0204a3-67df4422c68mr9211624d50.33.1795956071442;
        Sun, 29 Nov 2026 04:41:11 -0800 (PST)
X-Received: by 2002:a05:690e:1512:b0:67d:eb6d:7451 with SMTP id 956f58d0204a3-67df4422c68mr9211608d50.33.1795956070709;
        Sun, 29 Nov 2026 04:41:10 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm13727808d50.23.2026.11.29.04.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:41:10 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:22 -0500
Subject: [PATCH 5/8] riscv: defconfig: drop IP_NF_TARGET_REDIRECT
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
Message-Id: <20261129-riscv-defconfig-cleanup-v1-5-a1499084d8bc@oss.qualcomm.com>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Yixun Lan <dlan@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>
Cc: "Vincent Mailhol (Arm)" <mailhol@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
        linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
        Guodong Xu <guodong.xu@linux.dev>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=836;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=KYPpQJXfcnccmu0wBZ/phsi+sFYotHA+xreSur0F+Y4=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWbuVJU1RLz7L2K67GC/5Y+1GQ/cNPAnPpCq8Jnku3
 xSZqdLYUcrCIMbFICumyHL4aEv21lc+0b7POX/AzGFlAhnCwMUpABPxX8/IsOfoDOdH0Yf9rvOL
 n7O30Xw94VuU2RfjI8bGHoLyRi8DvzMyXPir+1dFWMxoJrvH98PbJqg9LOlnun7DdNGMvqAJK5p
 TWAE=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-ORIG-GUID: N1SMQw3YdqYJX0XrhvGJThPsnCVrK1t3
X-Proofpoint-GUID: N1SMQw3YdqYJX0XrhvGJThPsnCVrK1t3
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0c1d68 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=fLukmTYBo9EZDBhiJKsA:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX1wCftF+14Q5e
 LvOYu7VQPKpyiwIo7HyhayuwFMZKKw6QIUjqbUOEp4Yl7JplbesCFpQivUhAr5q3cmWG0ndZyv/
 nm1rbE6RjV5QhUotvovLdggpScFcpwc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX8D3FuPsMnOkH
 heAZr3Dq20m+5Fr9EiQBKuGLQ0o8S1TGAFa9w5o9osjpSSHVMiDBuiW66enf3UlLcMmMxfzK1hK
 vuVMCRnsQyuikSN0NpX8SDkZDobZtcx9khxFpPcCcNAWFUvOZVpRb23looH7wQKYvdXK//JFL1/
 5gPP2IIA70RyLa613SojzAGwWOSoHKvwZE3vQ3MLN+oY8bJhRCKHVwyYBnygq7CzCnAIgB0FPI+
 84fODmt9GqHQqnOtL3p6QFvwNqIZLq4DqBzHRdE1mq9TgiKAGHlEfhPxtHxJNiO64uxkN5XIw9P
 ba4CgkHZSwcFVa4TbACJLFhkPuhJjhe/9/8MFJoROlGdVIlzHbcG2bcUm51YGCzF+un3yeYXt7x
 iqVgdI4+KsLFIFyOWrnd4/KCIaze0HBziWbrFhdv5FdvPgWpd9TtsYwplCoI+j/ukjht82tSkcm
 wSB55f5WOsUAD8Ig/hw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290050

The defconfig lists IP_NF_TARGET_REDIRECT as =m, but the option is only
visible with IP_NF_NAT, which needs IP_NF_IPTABLES_LEGACY. The defconfig
does not enable that, so Kconfig drops the entry and nothing is built
for it.

The resulting .config does not change.

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
 arch/riscv/configs/defconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index d6ca6956ce918..6733f3fbcb446 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -81,7 +81,6 @@ CONFIG_IP_VS_NFCT=y
 CONFIG_NF_LOG_ARP=m
 CONFIG_NF_LOG_IPV4=m
 CONFIG_IP_NF_IPTABLES=m
-CONFIG_IP_NF_TARGET_REDIRECT=m
 CONFIG_NF_LOG_IPV6=m
 CONFIG_IP6_NF_IPTABLES=m
 CONFIG_IP6_NF_MATCH_IPV6HEADER=m

-- 
2.43.0

