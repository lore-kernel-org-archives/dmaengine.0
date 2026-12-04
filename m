Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383732;
	b=xwXhXv0geNNgCNc+Fqs/NGmpMmpbNAb9RgXF8FpWIp2MqrVWr7rlN7yvEmXYncUKUlSv
	 luJdB9hw9upbRkFioiQjnisJjF4a6/orYtJkRg6gCGM1Vs5DoqguGm2PQewvBQeL5MKvu
	 l5VcS4AaTBXoYF+0qkwY54crtHeIT56+++YwbAxcVz7DbUq0hr6C55ayeU2BgLA6pnvrb
	 GnHdU9tDHAXf2g7Kt/eiLFFT989A+tvJLkWEHAfMAfPijIRIb0jse2w6uG73hEoJwDmdL
	 ELGhA6Sfv+eyrMOIcSbMoiOQKSU4T3rQt51/dX88GrXhf6DDqP+1cyP2sXNxnWRaovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383732;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dVEUR7t/PGuU3qIPHElMGaRQCPoxdu88QTnmCllai6I=;
	b=ZMEpxMx74T4tnxYcu8kVIFobmJLgMxR2MokCkswbZAhFXWCORTBSrSowYM+qY4+bG75z
	 0qOVxpRlpoFbmxzoAOu/xQQTyyIA3LqRczDA/uORdbKPGn3GGzSrlLkN+YU85H3SF79EA
	 NEAqgawjLJ6l5nuJJDT282lxV5KM3VWqXwUMoLe/HwK/S7LKlHt8aLB7vDafVCZCmbngI
	 j4oAiNYIwCFenfErEnFYehNss6cFvuElVOjvwtCfe6OeyIa9TVdrcb0IlwuAUkO0rXQvg
	 SfyaAbaT+V+Cyz7D0rTxHaqOapuvmzbscN/FQXpHhu6pZ/lVJOL6zaOwtkezL5CMpHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCuPRBD5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B449606A322;
	Fri,  4 Dec 2026 11:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCuPRBD5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1CC21F00A1F;
	Fri,  4 Dec 2026 11:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796383732;
	bh=dVEUR7t/PGuU3qIPHElMGaRQCPoxdu88QTnmCllai6I=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=SCuPRBD5BJuDEAwEkQzgHYgcABUzufISX11eX7r5zjl4fFLhfUmuOHnJ8XFRvtxcF
	 pXAH8Uj+d3wv9u+jOSB3qlVIDrEAE1PmMEf9ceNJBzPJlc5elICOXgncasPFFKFxgF
	 8mc+9KEPSMeThDxIsc84Le/oOX6WhYxND8wscgEbmUzF03iN6DXO/DW03hkEM9LnW3
	 vMqzxsE6x4fX7ry01LLKWUFzx1tKYUm9BvsaJQrNPwvncwAM5eZPOE/OyZ7J6kEh9V
	 oOBLFQluT+6uiWOvf9UlHaC4dQV4NrgNFeFSzXTnIZkYhUMvwwWnzSVKtwy6c5aj09
	 MNlBaGHaCnEsw==
Message-ID: <c3e216e5-025b-495a-b658-1704cb3e1821@kernel.org>
Date: Fri, 4 Dec 2026 12:28:47 +0100
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 0/3] dmaengine: remove redundant
 pm_runtime_dont_use_autosuspend() calls
From: Joshua Crofts <crofts@kernel.org>
To: Frank Li <Frank.li@oss.nxp.com>, Vinod Koul <vkoul@kernel.org>
Cc: Ludovic Desroches <ludovic.desroches@microchip.com>,
 Frank Li <Frank.Li@kernel.org>, linux-arm-kernel@lists.infradead.org,
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261030145901.1393-1-crofts@kernel.org>
 <auS_PrwhMwhc5BNk@SMW015318>
 <296b2280-f825-446b-b128-f37bc41f1eb3@kernel.org>
Content-Language: en-US
In-Reply-To: <296b2280-f825-446b-b128-f37bc41f1eb3@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 23-Nov-26 12:02, Joshua Crofts wrote:
> On 30-Oct-26 17:01, Frank Li wrote:
>> On Fri, Oct 30, 2026 at 02:58:58PM +0000, Joshua Crofts wrote:
>>> [You don't often get email from crofts@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>>>
>>> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
>>> driver core is now responsible for undoing any
>>> pm_runtime_use_autosuspend() calls on driver exit.
>>>
>>> Remove the redundant function calls.
>>>
>>> Joshua Crofts (3):
>>>   dmaengine: at_xdmac: remove redundant
>>>     pm_runtime_dont_use_autosuspend() calls
>>>   dmaengine: qcom: remove redundant pm_runtime_dont_use_autosuspend()
>>>     calls
>>>   dmaengine: ti: remove redundant pm_runtime_dont_use_autosuspend()
>>>     calls
>> 
>> Reviewed-by: Frank Li <Frank.Li@nxp.com>
>> 
>>>
>>>  drivers/dma/at_xdmac.c     | 2 --
>>>  drivers/dma/qcom/bam_dma.c | 1 -
>>>  drivers/dma/ti/cppi41.c    | 5 +----
>>>  3 files changed, 1 insertion(+), 7 deletions(-)
>>>
>>>
>>> base-commit: d89e1d186ec9271bf78e62771779e9fc03bf0fc3
>>> --
>>> 2.47.3
>>>
> 

Hi Vinod, Frank,

Another gentle ping on this series! Is there anything else
required from me?

Thanks.

-- 
Kind regards,
Joshua Crofts
