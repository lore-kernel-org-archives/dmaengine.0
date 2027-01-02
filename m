Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885558;
	b=S3GE9i6chVVXORvOASlWhYNxIMIfTO6eQAzMvCdFVa2lDDUsfb3MUdjiYSnC8n6Zq5VB
	 v7lP1HzvaNEbh6i3L7avCE0EkE779J+94EWgcIjTGPp0AiL38Kbz+tPHK3DPV0eCQ/QIH
	 Jx4CerkCazF7A5BkY+8CkqAUssp0saAYg1UBVtcJEGdrePG43rrALNjLD47qD8GPEK66E
	 QMsKMK8QlLWj2E+z54V/AMvm0OZM49MJwQD0rLkYZO8Io/pHGsOrr2n1C3iIms37p0CFR
	 OIuRQcrgI6F5NvGE6tZc15CZWvO0cuZ3yvdkQ58p9uwYQvXMund4eYXBR6qLCWXTb7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IG6AE0IO5XTm8eF8iraFXJnZz8WZMQP8DUdOYJnUgnQ=;
	b=yH+V4AzmfwnM0mLh6tGo/DiGw7TGSu3if0PF+7Af3wRbj85NYQgAqbahceKdNcgKhRvt
	 5mbpB1xBbCceOFVIBqDtpsWizvfnWbCCZlQ+gCfz37UUcnb8L3+xu1NfZVsD57pC0qStq
	 wmKZju9RZJ+YdKZCFmLpCzfd/ql5JPxBeuU1Y2DZeQNnZMygS9UDtMgTkVTkDMTq5+Ic3
	 d8etxjwx4Wz+nazHrdB9D5R/A6hisNop5DJgr5Qzo6DFk0vX8lm6wxKMOeVHZqrTmy1QS
	 9h7iHDV3OpM7LeCi2wGubHjqqDoB0GT7YKy9VOtLMrYczxgHM/NkssLvcBuob78Jgng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlC9hwcj;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B41606A683
	for <dmaengine@vger.kernel.org>; Sat,  2 Jan 2027 10:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B41606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlC9hwcj
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf4c07bef1so8284585e9.3
        for <dmaengine@vger.kernel.org>; Sat, 02 Jan 2027 02:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798885556; x=1799490356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IG6AE0IO5XTm8eF8iraFXJnZz8WZMQP8DUdOYJnUgnQ=;
        b=WlC9hwcjowUtVZ3iPZ+/E5zuMMsjcEHYLxYAzXTO1dG5yBpk8F/Vm+ry4Rh+tB9ivS
         7Ua1VRSWVp8vJbWzxcCUs4+ZbgAaBPoD3WBC9GbZZ3i20Rq+BGh9XXTVCWR5Mpm99kQi
         oiAE3Bh7OiVJWdTgtymVNSGuUG8I7BeJMP3raErtOD/Wi01SDsy3uuff9fQkU00/BJhe
         5RCaR38+zK64Kq4im+l5XJm/5FSO7GhYiJy2Qmd0dryXdAB6/QrnawzqlHP/CwabTGf7
         oA+lCj+3y3Si8UXSIX+FpljTEH5kdxN24D0jjIm+FesFQR6bMVi/SNznPc8vEnfM2oc5
         XgVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798885556; x=1799490356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IG6AE0IO5XTm8eF8iraFXJnZz8WZMQP8DUdOYJnUgnQ=;
        b=2QsnWc/vYBpWwU1vhXi9uhh/7WxntmG5gwut2a9igkYuu5TqXJGQHLGPxMS3n7UNm1
         Es/kTn1YVT9VVK4lQH0TtxjzjOBB5v0pYgFKcL9Fk2rB3q57CNpJRY8C3Nzy5Xr2ksbx
         cfMNh2GFNPXOx4riQSZgNzhLIqOqrVnVicBILugbl/29gAEJXqWiFouyYreG0b7AR1n7
         HO1fhKavWzCb2cjcqDD3Tt7jM4KcdlLtStQ+NXCwT70MajFpNj0qblx6k5E4j6SC25Rl
         FJE6sO3nXzEg29RgPwx/KxNPNqox131cq21ikuMqzJdyYp2nCncmomBwQcyD30cD1IO/
         pNmw==
X-Forwarded-Encrypted: i=1; AL+hErEcnvsi/4M9cs2S9OlxGbXrij7FIMyiHzXPioMG+p5ExUFfJO5vT1gTXuSZ7mO7Ttdk77IHw/yzjY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzAkAVMV9R0B4mTUEqgb0vSlWTWdhZJx6DoIgEZ3Zw0NaRWKdP
	WZJy7QVe9BSYwXtPqCtJqmSJVipbf+y8dyD0oe+hBMdgCQ2yyeyEykii
X-Gm-Gg: AZFdTZe0vGkSYs/mK2Urdf/ui1tNXoiqlWf8eNAoO9khf656ioRGze59dAZwMdnEopn
	JiPeIPPLAq/2kFsJ/RuazxRjlFq1xSKyvhGk0gzBnu3LBobSHvNVmoU9TMBDXj4hgBC+VsXe4Gr
	RmuuGkH2odljbq5Cc4RASIxIrYshxWRChfE1jtSNHn9GdzN5wh3Ma6muATJZGZBhkd6p7dLege1
	KwneUYtlGcdN8ResV6Bs9RreV/I7oCUOlrzyQCU/t6FqUE0yEa5j9e+Qcxu2p7F6w6nFYpyZGe0
	q66otMCncEMqByomN/lZx2CAASF8Kl8ywOhBoA/4+06jgqll2ftZiQNKVyZvNZbo272WMK60Ybz
	LNhTxELYs+Y5dVlYe8FmKIfJlN148Epa4VAxrgAmzFb4+3qsNassaTNieyoicE0OurFZTPeIAjQ
	sB8Q0GJQxuMt0Rg5mu1hYK2VqIXX8U9cYL10FIa6Do0tYBs+23fMNm8iIhKyFQKunW6cwgaUgGp
	3KBmhVjJ7qm/3yKmIJmqM7P5dVlU9bD56aAE8soYelfHuPWHymkHB4GxFAVBUq94Ywyalg5oSRl
	J3wMY1+PbaW3yXhS/2dIwWu137tNT642PluamvYSa1k24v0+4ebwaEagbFlU6jBY6hPKVlMYFDL
	fM+i0
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdcf8b94ecmr556665635e9.5.1798885556120;
        Sat, 02 Jan 2027 02:25:56 -0800 (PST)
Received: from localhost (83-131-181-150.adsl.net.t-com.hr. [83.131.181.150])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1128393645e9.9.2027.01.02.02.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:25:55 -0800 (PST)
From: Dmitry Sinyavin <sinyavin@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Jakub Kicinski <kuba@kernel.org>,
	Hongyan Xu <getshell@seu.edu.cn>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Andy Gross <agross@codeaurora.org>,
	Stephan Gerhold <stephan@gerhold.net>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	dmaengine@vger.kernel.org,
	netdev@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] net: wwan: qcom_bam_dmux: Don't resubmit RX buffers during power off
Date: Sat,  2 Jan 2027 11:25:55 +0100
Message-ID: <20270102102555.797795-1-sinyavin@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230174350.2788224-1-kuba@kernel.org>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com> <20261222-wwan-fix-remove-abba-v1-3-b46ee0968956@oss.qualcomm.com> <20261230174350.2788224-1-kuba@kernel.org>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Loic,

I've been working on BAM-DMUX packet accounting and independently ran
into some of the lifetime issues discussed here.

I have local patches for deferred TX error handling, netdev registration
work during removal, and TX runtime PM reference balancing on removal.
I've tested them on an MDM9607-based ZTE MF283V, together with a
device_synchronize implementation equivalent to patch 2/3.

I'd be happy to test patches 2/3 and 3/3 on this hardware.

Are you planning to address the remaining removal issues in your next
revision? I'd like to avoid duplicating work.

I also plan to submit the deferred TX error handling fix separately, as
it affects normal operation when runtime resume or DMA descriptor
preparation fails.

Thanks,
Dmitry
