Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956093;
	b=LsXm/MPfIug6Ct87IUGlZMJ2x2N1uxoCoSXAfCpH4uoGSrplM1B0iVdgsoMqilebj/4e
	 ZVTuGVRWs2KIo5plv+6XNjknHiIME/PLn8K6GvcDVqTmsP7s/uwkmpPZHsRFsD+WITPM4
	 Zypy+yVa/tw5fD1RngLnBl8lXbq2XyKCzDcDZCAvFvPtwd55O8ooQZLxhkMG4ppmeCedf
	 sm7RMkT4GCC3jUX+w2MOCrNMLX+i25RPucI0e3sN4FlD1ZZkQdR7EUAv+I7hoTwoc8kgN
	 g6+mSUyfaMA+tT2qQETUB4gnKj56FJyp7LZXK2EbW2Nfxwms6/ddkaecYGk4lRZ72+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=be0i9rVaU3CzFrQyjoQibIQgV5x/LRFvP3D3ijVc9LQ=;
	b=2iTAtc7SDl1F6fxkNKetFHXCUFVm/me8G1ZgejUIM/l4HAFAZzbbdNXW2EXfLOBqoz0O
	 Y2pHeE5lIiFGWYLal9x5ytv8LzXRYZiJUKEa4prH4bVOMXjzwl3WGVMbBKfRPf5tIu8ol
	 TSYr/xY2NwtjcXNYx54PQn8Ge+eFkQX6VoU7DW0lRRpCBA4YtA0x2S/YaxkSO/sC5w/KY
	 T/vjLZA0rdGdyE7PlhqbGQtNFts3JrKZcEOH6j8r+X91upP8351vhV/EPTALvN+OKDtdZ
	 RopQnxquLMWTv3DhucWEoxQ98NxRYjxZbPxEJUmZRX8GM7T+RFjxJt7JifVzWO266Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SgIuIJ48;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DDKP31jh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB9E606A32A
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB9E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SgIuIJ48;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DDKP31jh
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAMeii3315479
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	be0i9rVaU3CzFrQyjoQibIQgV5x/LRFvP3D3ijVc9LQ=; b=SgIuIJ48XBDayHPs
	RHJ27DUV7ULu5IT6Kv+wqVYitLqJRxC2TWDBqtNDDkG3xL6jgROKKMVW5NPR/uY9
	iXUDYGBcKf7viRPzJ4xubK/3XJqNG0k6NPoCM5aFMJ4JLO01VcAilh+NUjZ9RrEk
	kaT+XMY1wxfnkqgMtyc4Oioy5mtrDvOkrp2Q55mynG/LerUdsT94x69g+HjpROWn
	gB1kfgNT9XmCJMX1J83Al+Y0EZN9bprNJGYngGp6JHjHEgNgS0pAFOoyAAlVUi42
	5fGV1K9Y/e7BcwDJOOREAS6CH1oTdU3Ki8HCRGpNZzzIALf4F8Nzi+lmUme74yP8
	EQTRnw==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7p9gk1w8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:31 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-677c4ca22c5so14257851d50.3
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 04:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956091; x=1796560891; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=be0i9rVaU3CzFrQyjoQibIQgV5x/LRFvP3D3ijVc9LQ=;
        b=DDKP31jhng93eP/7N89PkMG9p76OAlmeNGMMiwZBCOglC0ihOtcd+UhUdgOoPcJlj7
         5xrKRSNupXz1Jt/uA7BCjzBlu2J0E19sP8NN8w3Y9cM/ri/sfrK3AlHVbtIQC0r1BPeP
         1PyIWE65luv0CDG2BZ8DxffWoAljd0StvYeOZJee5rdONqzQuUiz20TS9J7LtvyRN+ON
         Tj10hqqB9zscMQmzfiH0B65v1yzDMjgo15z3NqNP2m9mB7HMaRJNJqTFQy1v3/x7S2EB
         CKSY1h/Qu6OEhwwEQN9m95qFLvvukK4EeoW/06SdFmj4ZtnrO3yAQWB50onA8sZcAse/
         mGJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956091; x=1796560891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=be0i9rVaU3CzFrQyjoQibIQgV5x/LRFvP3D3ijVc9LQ=;
        b=tm1PYEDnlbN4R4LEIEI0EVPxfGSuNO7+u7jqGgydwnehtLJZFPrGSIB1gO04kGLvV1
         nvPViDDQL9CBVrw/1oHTuBU8diDeTVY78xe8JLjFgtl+sWPlFeB2e6tFsynCoN09slyB
         MKO5Q+gAx7lLKswHHEfFFTf9e/3CuWzIGIbOUoiskEnQVOmfdIMhRA7Unfk6AcdEA5q9
         4hF6tfzUyOHKh1tj4ND/QCwyfU6K+SBzSLKkVkuTzM5p+kPLoRMRJF5cv/hLuT5TOkDi
         2zcLZzo7H+ZZ99UkaB0Xa0yUQA64EssObF50QAB/NiClevoHMYWHd0J5HJKv8XD9DrRo
         wwBA==
X-Forwarded-Encrypted: i=1; AL+hErHqwOl4K9K+4tbXTnP2BioVldoPIwSftsNyUTaZLTutHdzOB48R+wmacvQeOZSCYWwN+oX0UJG2vyE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+4TD1QQIXwaI1iLzFdeOgiMZMYUPNvBmkK0HUA4CdqSDL6Z2W
	i0g+zAPKLw7eGlMJyDWyvcEgQ+z24Lj1bFRtM0j92C9tBPbe3IXn2mMBFRjkXkwppwNPzprgrD4
	fwfoPgGAQ8xCSDGLKjxdbWfmFpoyjhP+blU6GrKFyRAOHh28ay7OYR9FomRDS9w8=
X-Gm-Gg: AZFdTZefwlFDLLuLWBFwUKXdL9/DWAmfbX7mqVs2apGgxZCpSSh7s96LjqHMIQ2tPHk
	RtFpc9HjvuPFbyYX0ogNWc5jIsbe8K2LX3xaPQ7X/zMonX3ciLujeZFNlaVKflrF73bkZyN+zpk
	xTVTXYYve8DNifr5owpyrfEjikjZiBaWCfMNoO0myJ4gmV9BRou/EPCd3c6d4uVztpPtZo1zqH8
	hRI86k0rQioQx3pyQLrXrQM4N/BjWpIotSnJYButARvSeyATFvwL+5F+uNMBtOd5lLtx46NKbQE
	XcpfoOs1Pzttp1/g6aOStUboUgFv8oyw387CN/3g7Gmw9SdnXRARHw8BxfSUtte6tY49kS4UBGE
	vwA0T/m6B132ui1n9+Qilc7pXN9G0f7/nfTudhVAsqV8ukja3fx29xN7xknNXc40KdB99IomwdU
	uaGcq5pAhNWQ==
X-Received: by 2002:a05:690e:1206:b0:67c:37f:a848 with SMTP id 956f58d0204a3-67df43cd8abmr13784612d50.20.1795956090867;
        Sun, 29 Nov 2026 04:41:30 -0800 (PST)
X-Received: by 2002:a05:690e:1206:b0:67c:37f:a848 with SMTP id 956f58d0204a3-67df43cd8abmr13784593d50.20.1795956090109;
        Sun, 29 Nov 2026 04:41:30 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330fe0esm13869509d50.8.2026.11.29.04.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:41:29 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:25 -0500
Subject: [PATCH 8/8] riscv: defconfig: move entries to match savedefconfig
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
Message-Id: <20261129-riscv-defconfig-cleanup-v1-8-a1499084d8bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1197;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=8kzWW5RhArquG34ZDin/ncGjvekRQmFbUR2/DapYlT4=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWXvHIx1Mn+q8yn6o3txh+/GdjKeP3w9RD6F3OaulZ
 rkv673TUcrCIMbFICumyHL4aEv21lc+0b7POX/AzGFlAhnCwMUpABOZs5GRYfvPlNfKDBt5j/VN
 VvL8Nc31OpOdyf4dBu7ixw+ci8niXcDIcL/9oueVmTMsq65a3v5g3r66QX7Nu0zPDPX1NdV8Fze
 qsgIA
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Authority-Analysis: v=2.4 cv=BuYIUoX5 c=1 sm=1 tr=0 ts=6b0c1d7b cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=nKchJXF44LsRwTFMFgQA:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfXwF4MRFsmSFUv
 7MNrrw4B8czz2t/MSIV5qcrtCxokQJNPJ0VQ7WtcOQ6MtZM9/gsffBs6Q0fcJTOuu6+5ovlf/qp
 a3LBVV4gOeE44eWIKG5LOdmS27mMziE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX+FddzcI7BVVl
 tpKoqnDXG44XaE6A0fP7usQ0kVL2QwJslMqy7Mi4yyayIGCwclxa6Zx+KIH641geu5b4p9B7m+F
 ZVaEEJeMmybjEOGnn9fbce3gtjxvxo+gDmWNnLnsjbYVdQlIwVOMSYOdtgoExb1QEJLw7Af9DNt
 ScnEZoG94w2SmaDe/c7DoWoUEHe0kau94mNvSRN8iUYyDutqmlG81kDukRp81B0TzqR1QOmnWD4
 3046E+H7JROGa+PIUmRKzqDGdPWwt6QKKQjST+Tz1nrdDNctW0YfyVyMa0USlCiPoJJKCzy9ILn
 v9bxBdFd44aXFzoQKqgJIbrsqXAntb4KEjvnwNEReG260eJtZTNMMuaFTBdNLAZjqNPSVFhbMkU
 H9RGPdftex0PKKZEP4KWYpk6NZAxzNN74Rhj+o0wuxhhpvFVNV1eCRDwDx448AM8uC7WQq5OJlE
 IETzKgcV68FjO5b9cGg==
X-Proofpoint-ORIG-GUID: FYzEG3omNG6Hus_zH0MNof3P9t6MU_Rq
X-Proofpoint-GUID: FYzEG3omNG6Hus_zH0MNof3P9t6MU_Rq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290050

DRM_RADEON and USB_CDNS3_GADGET are not where 'make savedefconfig'
puts them. A patch that adds an option at the place savedefconfig
gives it then sits next to entries that are out of order, and whoever
regenerates the file gets unrelated hunks.

Move the two entries. The resulting .config does not change.

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
 arch/riscv/configs/defconfig | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 7c5c53a039705..25b1b8f885ebf 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -183,8 +183,8 @@ CONFIG_MEDIA_SUPPORT=m
 CONFIG_MEDIA_PLATFORM_SUPPORT=y
 CONFIG_VIDEO_CADENCE_CSI2RX=m
 CONFIG_DRM=m
-CONFIG_DRM_RADEON=m
 CONFIG_DRM_NOUVEAU=m
+CONFIG_DRM_RADEON=m
 CONFIG_DRM_SUN4I=m
 CONFIG_DRM_VIRTIO_GPU=m
 CONFIG_FB=y
@@ -208,8 +208,8 @@ CONFIG_USB_STORAGE=y
 CONFIG_USB_UAS=y
 CONFIG_USB_CDNS_SUPPORT=m
 CONFIG_USB_CDNS3=m
-CONFIG_USB_CDNS3_GADGET=y
 CONFIG_USB_CDNS3_HOST=y
+CONFIG_USB_CDNS3_GADGET=y
 CONFIG_USB_MUSB_HDRC=m
 CONFIG_USB_MUSB_SUNXI=m
 CONFIG_USB_ONBOARD_DEV=m

-- 
2.43.0

