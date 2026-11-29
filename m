Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956062;
	b=waflbGLIUJ3lJWSyYY9xPy3elqB2ApwjVsqOk/oYzaX9t157aBQ0wI1PXwZNBNlccKAc
	 tLNhBPXbF5MuQfkSyuMAa5SzAL0MsK2n6i6saqOMjcQEHdWwHsuxB6SqzNznba7q+Bma0
	 twCceEUOcq375aEpMTaKA8C3GZYsxgScaU31GJGOmZCcmX4IeaERcr1yz8hZr3TfLedYP
	 e27llCnMcalWLa+sfogOCG8D/1+M6zmj0TnEMFWuZxA+0q7zWJwQdbW2N0wdbQuuDXWVs
	 kR+LDmVLeR6MsGv3jf1JEriqNtoDxngjVzF1z1h3LQVQrKrHr/aV3tMHHmpUico6xfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UWPofx8fSEHW3Op8TOwUMDyBJ+gP1uStf5OzAPcoa3M=;
	b=ResC1ljQTz+JaL7lwn2cRSo5KjjcgZQb/jB9g0+TXGDgk8qkX/6LVXh9Ba4ujnF2Jw1d
	 jzQGsBvex8TQ6pIsTsLEpB38Guh32dxBhk7YMRBTDM9XPMA5bRsHlAV8MOS3XWqnauD1O
	 beorEukSX7DU7C4kY33Z4EBuudfgrAFd+Vq1TReRC6Dqf8QkrBdAAkURkcQFxojQw1ce+
	 sYbWFl5AZcsSEorVbIf5lPiHZmvB6rTG+/N5uKP0SXabQKESPyD1XT5y6HRdm8FPL0PE7
	 F1PzI2g/gaGZSChBt4s06RXtEbHNs5z79fGZQYlluTTw7fiQFHnwjcpe6OQm3GjYZ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gjV5Zb3p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QMy5bh+E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90629606A31C
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90629606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gjV5Zb3p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QMy5bh+E
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALP0f2667152
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWPofx8fSEHW3Op8TOwUMDyBJ+gP1uStf5OzAPcoa3M=; b=gjV5Zb3p1VKrbX9Y
	5rrretJii1vFddVpSZfEHqq6l20NtjxhybNF2pbrDAAZItKDa0ekbGmRf9Dhez2Y
	T5WRvjjFxN4ibOQZPcGaSMYj1/RXdWedH0JoRtRnm9/rCWQdbv1DsJn0hYs5sbLp
	0Db/8NQOBKGmAVaxZX1urfGxmRrJWwJ+0w+ylGYOdN9Gk5Hkx/quVZ/wlsTaqieZ
	10aDxDWQIbuGAYGyuByB34lO5knAUmCpvYy3BXRYmaVlpyTlouRyabejU8QaGiij
	KZm6ImWX123+A//VaO6XvHDWikRlsVLmoyRc9FMck7W1s7Z+df7/C+Zbq7g34gq2
	z/M0jg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89as74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:00 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b3b7d66416so122091307b3.3
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 04:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956060; x=1796560860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWPofx8fSEHW3Op8TOwUMDyBJ+gP1uStf5OzAPcoa3M=;
        b=QMy5bh+E90J4n2SAztRiHNa18HxbJr3/phTNOO1Ngqa5xUl8L+0FJuMP/C+1M9+gU8
         LX29U1kMVxIXvQJZkaqTgt7cbHP9aGYW7/UYyNtUufDr9glWno2svsF8OwqDBwu1OkCq
         sFY/+TyZQwN65hFadFZxsy+E9sYIFYtHP7CTyac0y6f0KI/eN9vufkAw1JZqLyT9ye/e
         J8jvjjDC2cc8sfzPOsYuclY2ezZFo1G+H3mmjCPnKFj1Mzljd8uCvQhdD851G/gZn7eg
         YbDkPXDaPFVGqJvDIgMPHzz5Q7yz2ws7q0mUcgH09AbdI1mnlFIP7maEDpwGxBCxlnBz
         iPrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956060; x=1796560860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWPofx8fSEHW3Op8TOwUMDyBJ+gP1uStf5OzAPcoa3M=;
        b=j3WjK1JEzuO/n/rucBWzoLrfujs1wCMDXvhm2gnurFEzEqNeFST6kQXl5qp1m6TgF4
         2NlxXPqFatKzKvJiqiHfZKxJs0zAbknNVbZ1yej9+xzW4gRNN6wK1GnaAXQiEj9+9DxJ
         Lxzpr4jx0XnNTGV7aEgasJCMza49fuGw40IO2X/vUSlqGOjo1nYifNNqb6JWFU6qityT
         rqOl3j1vkjaadut/Ep5ZEoS+0CNXYoBebEvYrHPqym814N3ovX47lBgMMq7j1GHgPkoB
         87PTROFY0JfnZmTBnWuX/EP9Sk1dWCRJ0QSrfDZqNhEZegaIesKufOKvx85R8Gko3Mjv
         cbnw==
X-Forwarded-Encrypted: i=1; AL+hErFEoHtjEo10jEXp5XWxOKYc4/mmRDQ5x9m3EMMlogsLh9DN7iWOGsBXfUiLzTfb5riXJdc2TtL8MGA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0+Ml1lW628S9C7oW6gopCUPH/yMesocwvL6hIOC2ZXuy+rvZY
	Q8/YK46SmC+cG5NsAHVhP/Ftk3g2hVAnjfDXrAUWpntRe/zODsWQGtbFtQK4q5D8uuMb3/a/Hkc
	j3Z/KMvLok8EboCLNeSUIMAUw4+nUEozXwJNYteuElnYgssuDoF/lkvGSaxRlrDE=
X-Gm-Gg: AZFdTZczWGcDHuXCxlV1uS7ykFTGLJ4CwDPcSGUsxlKrCYPTdJN6Gfp4d/hZ5xcuvJn
	cGbvNmbPMjJq5DOVYyWbO6/bjBK5TcJxwSULmBnT67hx/66Nllh5/QomhM+c8Gxnguh4j0/c2Zt
	pHL6k+FfGyo64VlKNI4o6WURarD/hpJ/Ng1aGfYG8v2ZJ5YhaTxpxfhtZuvYV2Q0VGjROgR11iN
	ncc32WRs87y/VjWNjrc2Ml2BXeYWWntARFdYGknZeHpXjhLnUOOBYuIsRP3abnrT/JX3wzkr7HZ
	N/zUXt5VbgFHkJ55g4VQUX1pK14M1QspjxsLbSzTijdccQ6WfGp3WOKzWtJSOhqqXGDwbNkQOD0
	cksk6KKEI+8s/5jC1RdBkcOgfBt47gTQ9n1LQZZc5zZ+U7s0nOGNkMePJOELzGVSbQldCD1T5g8
	b5xonluOWmsg==
X-Received: by 2002:a05:690c:9690:b0:8b3:3fcb:2c15 with SMTP id 00721157ae682-8b5204d7b38mr98435117b3.49.1795956059631;
        Sun, 29 Nov 2026 04:40:59 -0800 (PST)
X-Received: by 2002:a05:690c:9690:b0:8b3:3fcb:2c15 with SMTP id 00721157ae682-8b5204d7b38mr98435087b3.49.1795956059141;
        Sun, 29 Nov 2026 04:40:59 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201b8cdbsm114670737b3.1.2026.11.29.04.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:40:58 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:20 -0500
Subject: [PATCH 3/8] dmaengine: mmp_pdma: enable by default for
 ARCH_SPACEMIT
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
Message-Id: <20261129-riscv-defconfig-cleanup-v1-3-a1499084d8bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1060;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=i0juEA3y9b8EybPVYXWKQA+IfZw6XlLIYIXXDyzHiu4=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWTuhNVoTXVztD26qUdII8mBkS1hy98w65zTj1a0/n
 AIYlvV3lLIwiHExyIopshw+2pK99ZVPtO9zzh8wc1iZQIYwcHEKwERibzIy7PJxm3riwXaPxfN+
 cRUqO3e9vfd05Qrt3KTr+8580/OsPsXwP7thHdu/08VST5Z+t3s3Sc5+95zfJ12jDka7Kyhqa/8
 W4QEA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-ORIG-GUID: M9hUcGSXk17IBJgSBlEEdJr6RCLBzt_B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX+4IoC7zc4yNW
 uM8t3FAlfy1j91kgOefxRgBayIpFOK4ygew/2DwDEFuhLpva5aG1IB3npqOAVy8OfViglBH/neT
 uTeb6c7werkvknCp29q05f/BWKiP0R4=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0c1d5c cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=l5blOpl95DbuUkWQbCYA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX1Zv+ob2/rAOc
 XdIa5ogOxmltvoASQ6kMpEm+ClHfvLCEvDNmMZIHNv+nmktjUNCCi+jvIybp46WCcVQuZgpjITg
 352QoEVGtL6Jwftp05Fu2SpYU0+FL56P4WeYB1C4qrD0uR69FrVcqV42MyvtMDXciA//Ocg559d
 eoCXj1hX9AB7AHAo4N7YLKYbPp7GTtM/YUpmwFkHpx4bCp9imego8mwlrABLQYkDrAIFq88Ijop
 sw8KRx94wZr+LpNMtuegdeq1VuZ+3/Sbz3A9INdiQdijdlqGZ6lp+3yUz/q6gqWvN3FF9JL7Ef6
 4y8Dae6I2SY5YxtoS08YZ/Poom3daj2jxHrI1aZokSXBvw93P0kzQJy0Fbk8ToDOiNiZ/eubuGk
 uPCmkGYS+FnBSLHwzecbdiS567mH7CYFSvzri20gmXFafkWteWsKw5p4+MmfYP42hxlK5eKygTe
 YW4ijqH8u1lSDdFHARQ==
X-Proofpoint-GUID: M9hUcGSXk17IBJgSBlEEdJr6RCLBzt_B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1011 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290050

On SpacemiT K3 the PDMA controller serves the SPI and the I2S
controllers, on K1 the SPI controller. For these platforms MMP_PDMA is
only enabled through an "imply" in the Kconfig entry of the SPI driver,
SPI_SPACEMIT_K1. A configuration without that SPI driver loses the DMA
driver as well, although I2S needs it too.

Give MMP_PDMA a default of its own for ARCH_SPACEMIT, as
SPI_SPACEMIT_K1 and other SpacemiT drivers have.

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
The imply in SPI_SPACEMIT_K1 is left as it is.
---
 drivers/dma/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/Kconfig b/drivers/dma/Kconfig
index 01f96a8257e50..eef2147c10e5f 100644
--- a/drivers/dma/Kconfig
+++ b/drivers/dma/Kconfig
@@ -438,6 +438,7 @@ config MILBEAUT_XDMAC
 config MMP_PDMA
 	tristate "MMP PDMA support"
 	depends on ARCH_MMP || ARCH_PXA || ARCH_SPACEMIT || COMPILE_TEST
+	default m if ARCH_SPACEMIT
 	select DMA_ENGINE
 	help
 	  Support the MMP PDMA engine for PXA and MMP platform.

-- 
2.43.0

