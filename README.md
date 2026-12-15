# Vacbusiness Global

Vacbusiness Global ni soko la matangazo ya biashara duniani kwa lugha ya Kiswahili na Kiingereza.

## Vipengele

- Kutafuta na kuchuja matangazo kwa kundi, nchi na maneno
- Kuchapisha matangazo na kuyanunua kupitia WhatsApp
- Boost/Featured, mazungumzo ya ndani na kwa muuzaji
- Kibadilishaji sarafu na cheti cha usajili wa PWA
- Sera ya faragha na mwongozo wa kuchapisha kwenye Google Play

## Kuanza

Fungua `index.html` kwenye kivinjari, au toa folda kwenye seva yoyote ya HTTPS ili PWA ifanye kazi kikamilifu.

Faili za PWA zinajumuisha `manifest.json`, `sw.js`, `icon-192.svg` na `icon-512.svg`.

## Supabase marketplace setup

Soko linaloshirikishwa linatumia Supabase Auth, PostgREST, na Storage. Kwenye Supabase SQL Editor, endesha `supabase/migrations/202612150001_marketplace.sql` mara moja ili kuunda jedwali la matangazo, sera za usalama (RLS), na bucket ya picha. Wageni wanaweza kutazama matangazo; kuingia kunahitajika ili kuchapisha na kusimamia matangazo yako.

Tovuti hutumia Supabase publishable key, ambayo imekusudiwa kutumika kwenye kivinjari. Usiweke `service_role` key au nenosiri la database kwenye tovuti hii. Ujumbe wa ndani na maelekezo ya malipo bado havijaunganishwa kwenye backend au mfumo wa malipo wa pamoja.
