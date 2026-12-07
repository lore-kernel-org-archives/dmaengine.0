Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632541;
	b=bFs4mJoWT41foHhQosNCV9/4vr4jOq/lejYO0NTw/9W+zlmAPbPO+asHbGTBSZ/Fi2AG
	 wOiHKN+v254Cn7N/xtClcclaop1MkoWENXKi3NI7ZGIqfiYENE6ysuoyfeWBqkdZr8afE
	 Ss6n2hwFS9fSwv7ZoGCaz+LZ7Tu80uLTv+lO+KcZ84DwtZqc8JJE4rsjroQhi+9tk5SlR
	 ZTLIHrjHa5CJBj1UdChBuNQnvv0teUfLu/ROizs2rDfkOH2VqTmIfbva/jodZHoa2h8UM
	 MTUTeLfcExUxRbdPpY0ZYqvOUrMMLBAV72cjfsSde8/4m54oGETOQqsgFkDBLx7mmvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KSJqdSwm0/tcTmb7vmadu09KcGgBpETpItMUI3PrjcQ=;
	b=iaXRoaa7UB9RkyS9Ra5snBFTnb0+2M+sERmoi1fG0fnjfi6L/01p9i8oaK2TT2PYITOO
	 ke9obxgZsxoynvf/Pm1UrtQIhCQMIbJf8acCaVzbpxWDNnMGEXztdfDR30vpbr+KmAsUx
	 FQa8QF0rE5j8BwK/QAWld40GCvhlvJn1nuzvgdz3qp4CwBH1zv2AmvFtPlhoP0ilp4jZv
	 0nwQRbH0FilQ3XvMOBQkNlHhLiDMLSvvjUBajcR2tRqTWHCqi2I8v2ygu+nuFWU4/dQ+i
	 YN8w18CdnTossMdq7P+Lj1Yzj1ztzJgpwex3oF9QAqRiddUQzgioZehSRPrFmUtHeEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9vqTJPr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AC4606A31D
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 08:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9vqTJPr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A5031F00936;
	Mon,  7 Dec 2026 08:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632540;
	bh=KSJqdSwm0/tcTmb7vmadu09KcGgBpETpItMUI3PrjcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N9vqTJPrgNQ0rJO5tP8JN/S14yHMcfnVkQYJ66FWZMOaSdhMQ5DzgqBcGZkjiI63J
	 hBnDD+4F3cXKhgSw0n7nwugckGQpjQXDyXkrvjgidSHdZRxD1bFnptegDtuzuCD43d
	 O0loP2pMOpk+72G6QY1NEHZyMN2tNgiCLn75mXvuH8UUqaasYgauvsYpOJz/uBhfn6
	 FLmOyr8OfCSd8QTlLwFL+pqzTZDppSU1hEms8wezbTJw3FBzUedTM+Vh+snKbfSdkz
	 eGSMJBoffpaCrS4NVnr2XDEVewtcLSbFfBkpG34Vf52qXZGyBpeiucWu2f26OmzhWI
	 ucq0ZlwYzma4A==
Message-ID: <sashiko-outbox-253582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] dmaengine: idxd: Reject shared wq mode without
 shared wq support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fei Yu" <fei.yu@intel.com>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207081819.550247-4-fei.yu@intel.com>
References: <20261207081819.550247-1-fei.yu@intel.com>
 <20261207081819.550247-4-fei.yu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:35:40 +0000
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: idxd: missing Fixes trailer for commit 42a1b73852c4
--

commit fd001905b52fcbe69e3f0db810bad0aeba81773a
Author: Fei Yu <fei.yu@intel.com>

> dmaengine: idxd: Reject shared wq mode without shared wq support
>
> On a device without shared wq support (no ENQCMD, or PASID not
> enabled), the wq mode attribute still accepts "shared". The setting
> only fails later: enabling the wq fails with "PASID not enabled and
> shared wq", and a shared wq that has a group makes every following
> device configuration fail. The attribute rejected "shared" on such
> devices until commit 42a1b73852c4 ("dmaengine: idxd: Separate user and
> kernel pasid enabling") dropped the check, when shared wq support became
> a per wq type property.
>
> Reject "shared" with -EOPNOTSUPP on such devices again, with the device
> wide check from device_shared_wq_supported(), so that a wq can not be
> put into a mode the device does not support.
>
> Suggested-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>
> Signed-off-by: Fei Yu <fei.yu@intel.com>

[Severity: Low]
This fixes a regression in wq_mode_store() where shared mode is accepted
on devices without shared wq support.  Should this include:

  Fixes: 42a1b73852c4 ("dmaengine: idxd: Separate user and kernel pasid ena=
bling")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207081819.5502=
47-1-fei.yu@intel.com?part=3D3
