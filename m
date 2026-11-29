Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956087;
	b=U6SuwfS2JnQQuPgJMkef+jHdEkDYMu+B5QgrqyLD5zsS2NzoQfJkF3zX0iepC4g794a4
	 n8Kob+dzT4wxwic50ma3E5QxRamZU8b93Bn2VazEYeJaDyTzIdisJAO1LBbAGH8zaRUqV
	 Gne9RVlLmp9MlMcFlXPco9fFLkUM9ltMpnkjg9+GGiN8TLQd12OOvPgq+OOEWu2DgoGzd
	 TyZzf9Or+tjXsUuHgSJGJn+Yek0fxODisg/rBZ4hanwZLOHh3ld6l6mq4N6JV75n00Ena
	 2ld9QM92Qkqh4V0lbxYReveAyUE3EwgG8pvRrmYOwZmOoJY7zvni+MUHCcuCeA9dvgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=58W0RaYVEczBB7OOZjsVBwyGo0HhVnbM2f6W64GTZCc=;
	b=GIZIZHjptYJ/8stdxydc/x4V+tLLnBz/H8Bz1aw6JVY8pB6tuhJ5LnCWX1YBDoFDzMms
	 QK9Leu+6bA/Fyn1/C7/JONjcs4KEwfoR43kIV539i8+nTqyc0qU1cnxZ61eDkA18gn5ZY
	 I4QN+d6fcAuPPhSCg19Q03BSi20WPzjz/kJ/KjZWDtPLKESBnj+c+LrxNC5M4OH3gUlvD
	 TyVCe2LM4BggafpdAkYeX/Lbq6FLkCI+fil2fYrPkq6MRzSIzR8evFW+BAR5hM68HTi/W
	 CMp60iOlyMfyun4CY1s/acy1GX621XwBvSOc/2upcSeCUoMpriYZ71rsiQuCQZOn88g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gH0Yp74W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kumCTCdd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE4F606A32D
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE4F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gH0Yp74W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kumCTCdd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALZMT3176891
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	58W0RaYVEczBB7OOZjsVBwyGo0HhVnbM2f6W64GTZCc=; b=gH0Yp74WL3CUJ2W8
	ziLUbDlNPWKRJrlst+JbdkxcarF+jCHDX1OQUpiESBthgKNnoowUaDd38cs7XLGX
	rq8hAyj/r71iG478ijHjXmqM6dhOhlhZ6DuS+upS3AArSpCo169KCcUuuGiG2Tjz
	hhp8HxH5KGuonySNy/g8FGPlKs0PMvLZeC+pzHQjEhOEmhC55kpSDj2j9IazKPez
	QbXzP8u9WnZghS839weHzfWKkfzhWhWOSRQIwRDPwKYeZ44ra1/uak6BApi1jd5z
	q+BRfa1jalx+i1NJSloGjsnOj7rWTn+dI4r9TZXqDL1xKLu5glDlNrn1m7FjE0CG
	enrbGQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7aw9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 12:41:26 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-836c416b236so142851127b3.0
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 04:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795956085; x=1796560885; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58W0RaYVEczBB7OOZjsVBwyGo0HhVnbM2f6W64GTZCc=;
        b=kumCTCddNqegF/XJ4PpIszaljGasJn3gdC16GilG8qYKLyzVrvqiTbXiIRtoo3oDRw
         86hE6rLE83mE1ktk8ulcl8QV2gtM/2JRV8t5tHAwOkpzlL3AtIPOX2una+nE0NdUSBaB
         NpFO7bkMKSuVNh4wNFiXp0KQnUraY+4uUtATZhDsizTfxlQo5uY822ETperXZx92/aF6
         YnwKOboPmcN2TyOBRwUsSL7DlcambWWPzSVRu4GKZX3nXYUVx+hhflYT0AQ6uynxGBqC
         QJuCqx/8RHX/DxurvLX/kHKelDZEfn941lcomrHcj9KmGDBqkf/21kPiDUC+tkKtTUR5
         jPFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795956085; x=1796560885;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58W0RaYVEczBB7OOZjsVBwyGo0HhVnbM2f6W64GTZCc=;
        b=RweySph4hrpeLOaC8uG5P3WyRA+VwqI/c6ELG8CJTuPl2cS+SXNrZOj+3NVFQAT8Vr
         UEALwFf7+J2ffTWVIIMf1HGOPZmrtlA4UB0Cj3eLpcG/Vzxj9lqoWjy4IG8F2EjYtIOh
         iJMaYdJh2SHXfpZ1rWeIccbR9L4+qY+csXbtG/gBjol33zchTEzlubw0KxITwzfz0GzO
         q0f6/iYvglyiBeU8n6Fgq5PGZpUBbgKvFZ9bzxEor6+1fdU1CwcKCBwoBo/GDpQv/RuD
         GK8oBPpDTPxsDy8phm3O21PP0GnQwKuKEoRf254aCWpir+al4i6VWFhd6e+0yTQd51yH
         cSVA==
X-Forwarded-Encrypted: i=1; AL+hErEgEj7mMWOODnCg8Vt+3VZxFkGwAxBp+oZx+UXKufkqVhlvVJ7NC16vUawEZkpxSvbqPiK+bK0YHAs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GVg+oPJc5mg6CxvLl7tGlfsvnitFBgKdApACV/wlPrGfeOfET
	3tCauoCZhLypQTDK4D638u3J+5H67myC1WojFlLPItjjx0AsMVGnK8FkxIpvoiOSeaCTUu3mkeK
	T0EwSm8VvBm6B/qI+pJ7l31JWZtVWBwYIPpKeXqVsDxRhOK9lXIJTntv3eFnOV64=
X-Gm-Gg: AZFdTZclCd74Zs0YU58WLasU8fbskK1k3GDxPnpFUa0IF95qpOc23a8q6Suy4Zsz/j1
	MxLUx6wht+4/a6lfy2h/gU781DUAni12TSNNiTIPIsgHBWNgopx6qkc2ZDl0090jH/U9YoEOjVJ
	AV62rCSFF0oqyEjbZXNvPW+koUeZFhUE+9lmV6Ij4EIbmmY3r1RSmYcd2wzMoXyI+zpxBhT5qlG
	zFirekp6j3PLVOs+fCfzW3mQwn1ojWJZt+QeRlG/RZEGhAJGHeZ3qJuXAqaovoKSvXpebjIQIif
	oGMNj2v2/eVJFKPfJC4stMhkbQ8JNQVpP1/BhXcIK48DP8ANlMMEEp5vRSN/EyR0v6tn8fa9s/U
	RlIKwv08v7uOSxSM3ugdAYtZ3/TNJ4L2O32VfkYGq9eb3SgmzrhOP2BhBqA74fxXkl50W+Srjsx
	6+SU30bywYjw==
X-Received: by 2002:a05:690c:b99:b0:8b3:504a:42e9 with SMTP id 00721157ae682-8b520436e29mr106440037b3.10.1795956085235;
        Sun, 29 Nov 2026 04:41:25 -0800 (PST)
X-Received: by 2002:a05:690c:b99:b0:8b3:504a:42e9 with SMTP id 00721157ae682-8b520436e29mr106439957b3.10.1795956084685;
        Sun, 29 Nov 2026 04:41:24 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028d89csm118277517b3.15.2026.11.29.04.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:41:24 -0800 (PST)
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 07:40:24 -0500
Subject: [PATCH 7/8] riscv: defconfig: list two crypto options as modules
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
Message-Id: <20261129-riscv-defconfig-cleanup-v1-7-a1499084d8bc@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=907;
 i=guodong.xu@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=m50UQwBXQWEGeMu/3ao1nQeWKXMuu0HlTkCdt9vF9OI=;
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmweWfvHjqvuK87U1v3pyjb7cOYEP89NfMKsq173X7izT
 vfd5Q+7OkpZGMS4GGTFFFkOH23J3vrKJ9r3OecPmDmsTCBDGLg4BWAi2r4M/7QVekzNF4VsVZ1Q
 c+GJfeAz2d9HE94HVT4VVdP8LM+aeICR4Y3mBd48T7u6gBjVOzKr1E/nBbm+kNRLuOVRdiJSuLy
 QDwA=
X-Developer-Key: i=guodong.xu@oss.qualcomm.com; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Proofpoint-ORIG-GUID: wnUo5zmDIHxaYSbx5GprDMil5zYjJSII
X-Proofpoint-GUID: wnUo5zmDIHxaYSbx5GprDMil5zYjJSII
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0c1d76 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=SQjESJM2I2CG9FHR1gQA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX0CR7po5OOxPT
 OTEDZCMgLspbSvQ/pRT0hrMl0bVoKHPYMzWPM6roAXGey1Kw5+U4LNz5GPN2b0lIQz4aKjakHZu
 y7MtFP7423ByUFnBtF8QXsjs24OoLJQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfXwQiugDuuXaU+
 TTydqJ3D+t5cHz/UD3EfEofrWhvO6SU9T9UJ38CZGaHoTfZI9iX3I7VIwsr8nsUvW9vh1cVjecr
 Ic/lMxHq9r3qTBYbuQtKy5z6q71mc4HTyzv/kodNiR1/eBU/y4f+f+60f+1xPPTmQaQpAjNcplI
 Ay51Tm4pDG1STH6O9gkdgiqpiqv/c1sD3BBs9keq/VnNDaPYxOVOmEFi9JcOhZxiTMbhO1txdgQ
 XM8lo5iptDE1Uss/A8DATsIAS/Rosrf+0huG66VK/kCHbh/ZdmoLf6rw4GnpfVxaP7dfY19NAqV
 T3E2TM2kTtI75Ejo+zTZZDmvFxH/sxGKhvSZbFXu60+LQy4BCY0COFG8zaY4ptXct8SN2FixuXJ
 ENwgDN9PSFAcBxfNn7WKLAxEg02i0Cp8ltdD5c5L0QbUbsGg9xEx2kr7pOHAdX4c5dVAwhogr1U
 RaCbh/8gvokEuaVY5xw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290050

CRYPTO_USER_API_HASH and CRYPTO_DEV_VIRTIO are listed as =y but are
built as modules, because CRYPTO is a module. List them as =m, which
is what they are and what savedefconfig writes.

The resulting .config does not change.

Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
---
 arch/riscv/configs/defconfig | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 38d81e8598b3b..7c5c53a039705 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -293,8 +293,8 @@ CONFIG_SECURITY=y
 CONFIG_SECURITY_SELINUX=y
 CONFIG_SECURITY_APPARMOR=y
 CONFIG_DEFAULT_SECURITY_DAC=y
-CONFIG_CRYPTO_USER_API_HASH=y
-CONFIG_CRYPTO_DEV_VIRTIO=y
+CONFIG_CRYPTO_USER_API_HASH=m
+CONFIG_CRYPTO_DEV_VIRTIO=m
 CONFIG_PRINTK_TIME=y
 CONFIG_DEBUG_KERNEL=y
 CONFIG_DEBUG_FS=y

-- 
2.43.0

