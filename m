Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737862;
	b=1yIPoKkvt+SgXWc45fh2FanysvCiXtohYL1O91iFEHC0zbal3qc8DS7bmT6opY14FRpr
	 935DfmeamM+lhZeN7nrHSMQis74NxKkZbmXi9RWgyuWbzYHa0SAmXzGI5ZmXVhUbP+Agj
	 sw2+F/bkf2UHjeqC+pkoGwDpot/AhYvOheqA3D88TEcKb5WxbvbTSfRF0myuZssKtpTYz
	 cw6uJ0vpMUvRtaqSmo+ovycMdpIx8E15YcjMNcdQMH7G+u9wQUmJXbbj8QtgDvPhMUWHC
	 8eQtdPk2JnMQssUXkaum65tXvOiKRWPxN457sBP01zurBNcdueQkePqxvJYoNPkitsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CS4NhcxvRRpgSYQhjIpNXYPlaV0XSBpgjjdoRT6MFrg=;
	b=IVMrJv10zXhC0JyCWdGkuYlHfPKMSZD+FWDrzv06WTOjKYxtvWlEiqmfE44ThVqTLVBN
	 SBbcrqs1TAiyII9iq1YFWpRL987g7Q66AxC3M59Ev47K8RVXkma2Y7XxX2Ug+EmEpcbZo
	 j/gJOaGru75x0hSdQjJjFugHRwyVPH6QkINR0ab8ihB+25wUO178Aer/AwqxVWJ+ukt8M
	 CFmrtNObYrbqn1qgMbB5ukzHDRE/nEH99LZlGTj0xFsE5qTBt4xV+eOsV8MTzXKlTV6ay
	 UlGkoIbQVCbOZHgnDmUZrIHWRwsU49p+fjJrn58qv1Vn4Dr852WOW57frOr/3ANIwLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M67qBV4+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEA2606A32D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 13:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEEA2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M67qBV4+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3828690f8f.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 05:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796737860; x=1797342660; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CS4NhcxvRRpgSYQhjIpNXYPlaV0XSBpgjjdoRT6MFrg=;
        b=M67qBV4+ZzZUlc/vNZiyN7ggOEz5izsw4vrja9qC5mHDDaIrfLGrGdC4ffaHLJNLf0
         uEj5A1g8pyuVgKhSITb2YLn7qPJCxb1dcpg8JGnOY1HrSUOaCTOYxrm7DMdQ1wRYhSp0
         srgQe5PcuQmybKFpovZnubreKKy/Az9W2ObRwjy3YAGXTVZnfxFXWyyZzupDo6h+1JKS
         fXbKvBFcQZXY3s8oDzoK9hFFZ3j+UCxByW0v9+8jFANqElUsE5+fFtkumqPUSihFqtVT
         tSZ64Xo1R4RssRpJDAnzZCj9mgUjIxqESttinm78KdC9WPMPcfS4gzF9hYh7jiLA3xPp
         6hpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737860; x=1797342660;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CS4NhcxvRRpgSYQhjIpNXYPlaV0XSBpgjjdoRT6MFrg=;
        b=qcMeqpdaGAfVuz21jVB2KeI5Hru68qnC6hCVnkzmSkqEhN12vTvJa5zstdsG7PLnPK
         cmBy0+c5KZfNROh+PZMAWXAS6j6TizFAoZrxpeu/QzRmTj/ZwkzmbRM9gMeta6ADz8Y/
         UOsqmqCAU8/jDRGBsxHhEaqIUWOkyPEJvwpjum08rNbO3uFjffpZ6kUKfynoFaq4zo/3
         P01gJu3NyqZMNFfWfkInil3svMHUt8Iq8tK0Ct/M0xWVxtnthBMhr2AHnIkmG6fSUdMr
         7/97d+JL9tfhRjx+NXsAiLTP6o3C95OlJSfuN0osjjZq0yvqtVcHGo2ZqG8RQUsHuJU+
         AtHQ==
X-Forwarded-Encrypted: i=1; AL+hErHewhBrDnkmEtzhTCmeMrD4WFrM+yvSEsJ3yKw34qf8inSCQcZKg3sobyNPXlQZ6DDAlogcN5gjV4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7sLNphX7qzS8C6MQH4W2n9Zwz/I+lEz71sy0mpqSL+P4rFLA9
	hyKGPHHQutVi4ib3h2ON3V58ZIzq4mjXsF2CWeeukzUkZoM5DkxjZKf/Jzyw+/B6rJo=
X-Gm-Gg: AZFdTZcWVT9NXasJ1wut189dMt3E1jl38Z8Xofz/aPp0fv5P+jIxkB6VWTqdqUPKyi+
	oCQnsTiLWr3WHC1eU+kduRpc9edzCk7IASqT2rNpsM8GnTtgWpsupgolCH4zTEPWpYHpKGsCENS
	iiKoviM4FARdyLaoZWhNiJ9D+WJ6BpmSUcsQOxKoajc85Bt/OwgEkm4+v/aBKGQl9u55y6sQFg2
	hYGIGEHce+l8rDMQr6WGGDdap6xufr1BS3n1Vprxzwg+aUK3qkM4gK9w8Cjsd2O3G27VzKFinuB
	JNFoMoo6PwoDHAgqGeGC8yV9b7T3c8dvv0LLVBMf52xVXtESVMDYe9ui7YjKuK1mpq6IAYasjR8
	fR0LfNaHvomzQdAO6hl27FbGwBwLEqdOMNeAhGCU3DRGHAifxk4eWbT1LpbuXtS+GUv9PUThvmt
	/+ZYj+5qZuhuqdlqgarv/z9uH8tuM+1GHZ8500LBpE3VH1qqkaMYjhiB0UJIkkStj8E30++HOly
	OZfOQibqFH+rB+O8FqzHVc/3peaa3nwMC/P0miBqks4CQongrlMzozNI/e1C3LV5aZYwpb2K1f6
	F7fn6pu3FPdNXa0EJeH1BFmilYwkdTcd0mv7polvQJ7XfI1ZP4PavnpjxLIpzCA4zvsQn2DcVfk
	=
X-Received: by 2002:adf:e010:0:10b0:48c:58d5:30fb with SMTP id ffacd0b85a97d-4d1e2a13060mr20444846f8f.5.1796737859694;
        Tue, 08 Dec 2026 05:50:59 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d1723b8ac3sm29735125f8f.13.2026.12.08.05.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:50:58 -0800 (PST)
Date: Tue, 8 Dec 2026 14:50:57 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Andy Shevchenko <andy@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org, 
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Viresh Kumar <vireshk@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH v3 0/2] dmaengine: Use named initializers for arrays of
 pci_device_id
Message-ID: <axgKZ5jYOFO-jxwi@monoceros>
References: <cover.1784547700.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vm6jsgpksmpxasct"
Content-Disposition: inline
In-Reply-To: <cover.1784547700.git.u.kleine-koenig@baylibre.com>


--vm6jsgpksmpxasct
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3 0/2] dmaengine: Use named initializers for arrays of
 pci_device_id
MIME-Version: 1.0

On Mon, Jul 20, 2026 at 02:03:47PM +0200, Uwe Kleine-K=F6nig (The Capable H=
ub) wrote:
> Hello,
>=20
> the objective of this patch series is to prepare drivers/dma for a
> change of pci_device_id that requires all users to initialize
> .driver_data by name. See
> https://lore.kernel.org/all/cover.1780048925.git.u.kleine-koenig@baylibre=
=2Ecom/
> for more details. (This is about platform_device_id, but I intend to do
> that for pci_device_id in the same manner.)
>=20
> v2 is available at
> https://lore.kernel.org/dmaengine/cover.1781161455.git.ukleinek@kernel.org
> .
>=20
> Changes since then:
>=20
>  - Rebase to current next
>  - Add review tags by Frank Li and Andy Shevchenko
>  - Fix commit log to talk about the right device_id type (i.e.
>    pci_device_id and neither pnp nor platform) (partly found by Sashiko)
>=20
> Note that Andy prefers the use of PCI_DEVICE_DATA() over PCI_VDEVICE() +
> explicit .driver_data because the former is more compact and the
> follow-up change to struct pci_device_id could be handled in the
> definition of that macro. I disagree here, as the compactness is bought
> with quite some magic in the #define once it handles the union, and
> being explicit (and thus less compact) has its merits, too. Additionally
> the affected drivers need an adaption anyhow in their probe function,
> and switching both .probe() and the .id_table in a single patch seems
> right to me. Because from my POV my subjective opinion is obviously the
> right one, I didn't follow Andy's request.
>=20
> Best regards
> Uwe
>=20
> Uwe Kleine-K=F6nig (The Capable Hub) (2):
>   dmaengine: hsu: Drop unused pci driver data
>   dmaengine: Consistently define pci_device_ids using named initializers

There is some disagreement about style between Andy and me that we won't
be able to sort out. Can we please get a maintainer decision here to
allow me progressing with the quest this is a part of?

Best regards
Uwe

--vm6jsgpksmpxasct
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYCz4ACgkQj4D7WH0S
/k7yWQgAi4IcO0XGkAQCSomRyVNRwMk39JGIujAMR5vN6TObpYPf7JKQUJwB/qYF
2mybhxaVJ6tkgNWrFvGbgKO9+ZaD2W+CGtrZdz8dk1/Ol9ZrF/6xmVwEAIRLoISa
wdzklsiwaDeBdeaebZeqWHpXOKw0JGubqpx4dRg36VrIB+3c+5QBWfChOE6Tb+47
EpY6sJgCs3OYaN4WUmhkuINyfn6kVin7C5l7avWc1HrjM2gCRYZRkuNImiZBxIDM
B91CEezwJx9uhjLbpOhtrJMcaO7hbSq/v2GFTgH6TVAkNUksgyEatK7OwC0frudM
iBzvUc5zfSus3and11+erCrcAI//VQ==
=ERTj
-----END PGP SIGNATURE-----

--vm6jsgpksmpxasct--
