Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338267;
	b=gNbof+CCZDWHqWuD8hiiE+s1uT1QgR9VQnGn29GqvuSu/8A+Ez/IMwHjq4HWVtiFkz+b
	 YArfT1MULoyY5IqlVnk/fokJewGJhYZhHNFaHyl9JYFuMwf/vtfainTmwKh8iHsB7dVIf
	 d0xOD5IPPZtRGM1z5kZtNjFrZ49BPvmbXDxqbd1fx5dCu8eo2JpfJAk7DRzLOiiyisfG5
	 OQKfyYidVazCZ2rCDyx6bDze3DnGyWtNqMiXDGRJyjNlXzfvB5kz2bJ072y9GCAbB1U2d
	 y2Q1sTMs9yXnZ25R15dhFJ+aA/MDwz1TWXv7jLUm4l6FbVoSFqjVxgIOryCdOHZcakw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338267;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=GEMAMK7JVL4aZrFa0NYzBCT/hipP+sL/kjeZ89vS88A=;
	b=Jp1Mx6QEi6YqXVsJd+yaapiNeflhc/BcPiKmVG8tmS2FrvKEgKqW40vx7LPAqa8N1cUQ
	 o/ykobJV54crUpOnzxluiMBYQeh4eX2Xbvq3xU5tmIYYA/uk3bfHHqBz+GX0/q6KOXiLT
	 1of/EHvafwPTRhoyWW5czdnJ8C/hGiKIWZeUuQsOpSe8DEMphsYjL/ZB7883wGgLMsmp6
	 01fT5UVTyF+JMhPJp9P6zVmLJWlrQG7wpGdCqkJYdi6WO6mbTC+B0PdHJbWfaWzcz/9HJ
	 KuKcTNfGeFK9j7J6g35l6PkeESRThAIm3HkJba7Fz7qkEXFBV2/LTMLCUz+stEyUPAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+Q86cBW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C857606A31D;
	Tue, 15 Dec 2026 12:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+Q86cBW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB3891F00936;
	Tue, 15 Dec 2026 12:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338267;
	bh=GEMAMK7JVL4aZrFa0NYzBCT/hipP+sL/kjeZ89vS88A=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=R+Q86cBWGc49bj3khS0AhO/JsN8/lBKI/TNimMP4RS86MBVNCjG+xAkiewIVsNDLr
	 VWkgKWgZRW6eKlClVsI2RUCHvltg55dd+xYLGMmBI0QN9KhljhC/iTjSIQyGkir27J
	 38/W3UFCi5L/6y2/Lrhd2ooU+HrGcD2yDjELUMe586Sy2PGQdbu4K4XRTmZbvx4w/x
	 tcQ4B72hvFHl0R8f8zB1Acq/jA9tDn8tCsApbigoLrs1Zx9Vz61490lwoV9eZIbSj/
	 rZT2JuP1uogCGqbuGhuALlpf00m+KM0fRm446ziORNuDTCgWAGcoxdGIBoEMcyS/WJ
	 MKov5sVjptFng==
From: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>, Rosen Penev <rosenp@gmail.com>, 
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Frank.Li@oss.nxp.com
Cc: imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
In-Reply-To: <20261015155616.3068503-1-Frank.Li@oss.nxp.com>
References: <20261015155616.3068503-1-Frank.Li@oss.nxp.com>
Subject: Re: [PATCH v2 1/1] dmaengine: ppc4xx: adma: remove unused
 async_tx.h include
Message-Id: <179733826452.276377.8651322941827509265.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:07:44 +0530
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
X-Mailer: b4 0.14.3


On Thu, 15 Oct 2026 11:56:14 -0400, Frank.Li@oss.nxp.com wrote:
> The async_tx.h header is not directly used in adma.c; all required
> types and functions come from dmaengine.h which is already included.
> Remove the redundant include.
> 
> Reduce async_tx.h user to prepare deprecate aysnc_tx framework.
> 
> 
> [...]

Applied, thanks!

[1/1] dmaengine: ppc4xx: adma: remove unused async_tx.h include
      commit: e41543a4c5c7f3bd7877c46890f3677a3ae6ded8

Best regards,
-- 
~Vinod


