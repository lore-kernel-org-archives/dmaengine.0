Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932302;
	b=an4e6O1bthLoZkkKNs5kaoFDO2Whoxn6bvoSI/z3Vp9gJvcnBkIsQIdEu2TliuVUAAJ9
	 qbCWKqBJmHatVSxw5fFOf5vWMH+G+Wjpe6iw0u+CHlPUGIqKLNRetCqKcFar17JDaS4FJ
	 YvpHHBC0P0666A9Ugl3+k2Xrszl+w0aZdfmYfjWNtsvqwfZT9tOrGv7+iPVAYXxp3PH/n
	 /AoShAJ0fuLvGCF4Wfl4kNekeQHnJeTzRuRdVfjQ960A2YZ4DkvNXkl2aLK9qBMSh7mIi
	 l5a/y6cDZjdparh11WVL2xKYjzXX4ACf/wVPfgggy3mF8JiXUmgTN83bzvGzg9f5yRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RSZDhO61odEsmCGVk8Wfe41ERHgO/R/FsFJBJ8vqnpg=;
	b=aJ2WXKccrabDMw+mTbaQvJ8qH0jC4jqBGV7mr6nAusKFY0Gyr6NPsIox306bxxTaeMuz
	 ZDOrOSNuLOx9Rrv6zRY5gEgYqvADSJHdbCPk4J/gx4FZ7EUqxjtPFt4Sqlst2xnp2rrVe
	 0Rj1t+gevDIlt+s1ycKBMcUKl4KlFxLiyXYW84Icbk2g5N6b+AUHvd41Bc238dBRa9EqZ
	 gwt/jjapeanbXv4gnYcMVi6Z2gmHRKVh4404RiK/mN9M2QXzQH6S/EpExX4U0FqBp1QO6
	 M3r0XP/8O+I+N3ylH1BD91f4/a1qWwFmx1rkfviH6oem90S6zrjcpeoLNeH1NEE0TMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ct+Pi94o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJEsOMRJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5D8606A338
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 09:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5D8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ct+Pi94o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJEsOMRJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BllQ2187588
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 09:38:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=RSZDhO61odEsmCGVk8Wfe4
	1ERHgO/R/FsFJBJ8vqnpg=; b=Ct+Pi94ogd1eCRqPXcwDEpeWLcPLVUgMupDASS
	0YbSHim4pZgrk1g7k5WdSe1omvBOPBz2fxT+/9ZkAbHZN1Q20WakXLCvU5+vsMEq
	5nY8JudO1T9eXHf5OkxMNIhcrJfoEJYu/gOLOuKylkh5Jg2SKwDLzukxQVOTsbx8
	HMSM5twKNXgjWUC6YbJ0QK6kzTTx27MClFjbjIXJaUT/YwCnfDug9gK5bn7kRllV
	6selrICcG0UUn/lmUu+2D+quS3fikEJpKcvBX/NI+tXj1h5zDJDzemFc6goHLRjj
	sgmzeFwb518DeziYWla6Er64AEFSUf6EyZ7//xf3CZoIlS4Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc4034b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 09:38:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953c4593a2dso83722685a.0
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 01:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797932299; x=1798537099; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RSZDhO61odEsmCGVk8Wfe41ERHgO/R/FsFJBJ8vqnpg=;
        b=gJEsOMRJFG3+kHHlfgU5jlMtHBCGuDreXNpeT3U26AwojJ+582igbi5CiISZf7Ik1X
         LoZ7dHHCTJaIzbi3hb5cTRGdOrMWthQYeCCmFtkrySJsMRLdgEyMoUu88HWXXT9RyrFX
         StopzXJtlVwp1qJH2RFA1Ym/k5qJy9aOQrA59C/hcOSGOhFm4iB8tW5iwQjLrAswAUJ/
         r/CtG4+aSVvak/l8kXXx5H4bW/PSZf8joYhEEFgPlcz5Ekdi0Bx7rvJgM9IHHAQ4kPxO
         QQT1or0VFBQajRP/VBS/mUfHnQCm1Iq7N6pGe1ZZFueCVbf0E81TcmuhHTsLNAiaApO7
         ke4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932299; x=1798537099;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RSZDhO61odEsmCGVk8Wfe41ERHgO/R/FsFJBJ8vqnpg=;
        b=U/NywHIWM4t8uPveQZpvVgqeAjX75iBAf12bnmdo/CSVbFKhWQuGh5sMl4lLc4orFj
         RdUHFre5oUTIG3IPyEZSOEyNzK8wD1h+xeC1mNzjkuWPh5NI+JswMDWoCwthXWqNBzhL
         UD5ABgyj/L4S+Y7FnKlB0XgeAZIJ+PxHr9+be2Ct93bme4fMhwB+M/AaZg0mhPFIBEwy
         ymtzMtJNVNh2cirnRI4xSYgRwC3J6MeqQquT2/wgJWKHnUqNFDwnnDlH27m61eh8QXSL
         cg7x35/9UAhZoUGt1cZ8+69bBm2+a13avvnCzfpJ22/t7ehj1BYun3An16eBLG7wqitG
         tadw==
X-Forwarded-Encrypted: i=1; AL+hErGmuOxukBXoHMD61JFnXvvXvki75zWZ5YBeWe+ZtM8R27CpmCuJmk8A92ZShaRyL4iHqB7wpo5456A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwOc4wScrCtjgN7oBPe+Uf2pv/cToqjSoz9JYGvyMtiQjNhmbK
	88gU/1Ho84a29kIVwyyg7+DrlpM9mbMhUzOiSLBEMKf/pVhy9jv2ZTmtANj6fHDSSdsJs9tq1Jf
	op4We96YWqpFfN4bA8BobJij3o/xFNfG80H8G1qupYbz9WT2Pf3tPPnnsj0NVTTg=
X-Gm-Gg: AZFdTZcwRa5sx4W9Lbsp9BOidh4cyGAP1tHrdtvljKwKYdFxMkRQH4g4Z2DRosVQsBg
	xVUjtcfhejkT1wlb1MmLO3wXvOWouVkORqoSrQPvCJxZ1E0G2I2wx/gcy0KjS/kM3kP8TjIEjJz
	2i7xTxmSaQ9l+J/6F5NIxM4zRRZ2B3dM6GlUI+lPitomtIN8pqTqMpoXpta9SNBXqsnv2f1mEo6
	ZheBQ42FvqBQ1Z0oFD2HseU6WAuk4od6WPdwdJ4GQ+l3v9UI3yanjXm7leZBFSrpLVrcFfTMstk
	2Zreq0+X6eMWZHDxaxd1FGb9/XPzOM3HIJOcKVRWqEcrGRfjD6DD45Po/0Rh9nNtQ5dBlozbZUC
	l2ZqFL/3bmbc2HjaJ/drbgA2s+uLU/HF5s1C8RohfQ8GCuwGhzjpD/+qMFm0FXbwvNXoZvnuqed
	VJyCGPdM+RxpF6RyNeYHScw/Y/d0UJAEWo8fyFnqYv2jei9rhHpsAjYcnO/oeCopS0XVDU206iv
	diz6zZvfJvrNQ==
X-Received: by 2002:a05:620a:aa01:b0:94c:8549:9a23 with SMTP id af79cd13be357-9562bb2d939mr193227185a.43.1797932298969;
        Tue, 22 Dec 2026 01:38:18 -0800 (PST)
X-Received: by 2002:a05:620a:aa01:b0:94c:8549:9a23 with SMTP id af79cd13be357-9562bb2d939mr193223385a.43.1797932298502;
        Tue, 22 Dec 2026 01:38:18 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm18183548f8f.0.2026.12.22.01.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:38:17 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH 0/3] Fix modem teardown races in qcom_smd and qcom_bam_dmux
Date: Tue, 22 Dec 2026 10:38:15 +0100
Message-Id: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQqDMBCE4avIPnfBBFTsVUofNnHUFYwlabUg3
 t3UPn4w8++UEBWJ7sVOEasmXUKGuRXkRwkDWLtssqWtjbWGt00C9/rliHlZweKcsHFN1ULgq76
 jfH1F5MmVfTz/Th83wb9/LTqOE+PUjZB4AAAA
X-Change-ID: 20261221-wwan-fix-remove-abba-1b759eaec5fd
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>, Hongyan Xu <getshell@seu.edu.cn>,
        stable@vger.kernel.org, Zehao Gao <gaozehao@iie.ac.cn>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: Iq-QYttWVM48HA66pS39glsbh3h2Yk1D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX3dvCPnETQi2D
 uo1ZSnujnk0MLZVuGbmDnwjzj6JjXzfPGcbEsLcJD0bk0mMWekzYZmP3eR8jSNfXH3Ys7G6d9R7
 Y4r1CNka6VsiaPpYeRy6gp3cvHajjQ0MrfZ6cJVt/PWAvPEGU9upIF+1R9IRpN4AaIUJKHUBwYS
 ERHvrrOSqZR1tvzNiHGDsz5Tdl8RmY9Vgpx3x0uL3JPFnCgf4tLUYAcW+hLR7+v7ZpfPtJ1nSBB
 ApMbE+724knIzX/UQLprKwZ4i8rvw0xvkHkEQYEoXoXt7RTg2iPZLU7ALW4Ub2jvPOFZFrUhnyZ
 O3K8uo4NFjGnaMwbO27IKS5MD6KS3oOWwGCOKYrX+qjeaPvZvDhIQR/QwlQ8jIvbX1WYCVwArXk
 6MgDMfU4XglsWYW4ccGsPJERZars1FuieV52WLA3kQ0Nd5fChv4bIM2vV2aSsphvACTa1xOpAc7
 IEhmtVziEJYATa7BJrw==
X-Proofpoint-ORIG-GUID: Iq-QYttWVM48HA66pS39glsbh3h2Yk1D
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a450c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=D9MWrs6U1FaRTx3dt3EA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfXwqDkfbcdKMCF
 y/CpIzA5sR9TMYn5ZtpcYSDErpL/V2aXkxxuVGb6xM9+m5aLuW55Kv1M/l44+kx2HRyRlnVKE4M
 lGAcJ/gRMmaWi9eqzbAZuMvHet/8570=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220022

This series fixes teardown races in the Qualcomm modem transports,
reported by Sashiko.

Patch 1 fixes a deadlock on SMD edge removal. qcom_smd_unregister_edge()
disables the edge interrupt before removing the rpmsg devices, so a
sender blocked in __qcom_smd_send() waiting for tx fifo space is never
woken up, e.g. after a modem crash with a full fifo. Since the wwan core
holds the port ops_lock across the blocking send, the remove callback of
rpmsg_wwan_ctrl then waits forever for that lock. Close the channels and
wake up the blocked senders before removing the devices, as GLINK does
with abort_tx.

Patches 2 and 3 fix an RX DMA use-after-free in qcom_bam_dmux on modem
power collapse, where the RX callback can run concurrently with the RX
channel teardown in bam_dmux_power_off():
- Patch 2 implements device_synchronize in bam_dma, so that
  dmaengine_terminate_sync() actually waits for a running callback. It
  is Hongyan Xu's patch, picked from their v6 series [1] with my review.
- Patch 3 prevents the bam_dmux RX callback from resubmitting its
  buffer once power off started, which would otherwise restart the DMA
  on a channel being released, into buffers being freed.

Patch 1 is independent from the others, patch 3 depends on patch 2.

[1] https://lore.kernel.org/all/179474327647.103840.9539614513141118915@seu.edu.cn/

Link: https://sashiko.dev/#/bug/linux-cc872231-49bc-4885-b7bd-483aced6e1f7
Link: https://sashiko.dev/#/bug/linux-bd9eaac2-26d2-48cd-b7ed-0c2144d48e33

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Hongyan Xu (1):
      dmaengine: qcom: bam_dma: synchronize outstanding callbacks

Loic Poulain (2):
      rpmsg: qcom_smd: Abort blocked senders on edge removal
      net: wwan: qcom_bam_dmux: Don't resubmit RX buffers during power off

 drivers/dma/qcom/bam_dma.c       |  6 ++++++
 drivers/net/wwan/qcom_bam_dmux.c | 32 ++++++++++++++++++++++++++------
 drivers/rpmsg/qcom_smd.c         | 14 ++++++++++++++
 3 files changed, 46 insertions(+), 6 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261221-wwan-fix-remove-abba-1b759eaec5fd

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

