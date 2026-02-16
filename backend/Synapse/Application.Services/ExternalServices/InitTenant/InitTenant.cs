using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.ExternalServices.InitTenant
{
    public class InitTenant : IIinitTenant
    {
        private readonly ISynapseContext _synapseContext;
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        public Guid InitGuid { get; set; }

        public InitTenant(ISynapseContext synapseContext, ISynapseUnitOfWork synapseUnitOfWork)
        {
            _synapseContext = synapseContext;
            InitGuid = Guid.Parse("1166e121-c09d-4033-8531-5475927e646d");
            _synapseUnitOfWork = synapseUnitOfWork;
        }
        public List<Skill> InitDataSkills()
        {
            var listSkill = new List<Skill>();
            Skill s = new()
            {
                Id = Guid.Parse("1166e121-c09d-4033-8531-5475927e646d"),
                Icon = "LOCAL/ICONESD/IS/20ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png",
                Titre = "Adaptability/Change Management",
                Description = "Faculté d'aborder le changement, de mener ses réflexions ou ses actions à partir de plusieurs scénarios",
                Tasks =
                {
                    new Domain.Entities.Task()
                    {
                        Description="S'orienter vers un nouveau métier",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Utiliser de nouveaux outils de collaboration/processus",
                        Points="100"
                    },
                      new Domain.Entities.Task()
                    {
                        Description="Travailler sur plusieurs sujets",
                        Points="100"
                    },

                }
            };
            Skill s2 = new()
            {
                Id = Guid.Parse("2166e121-c09d-4033-8531-5475927e646d"),
                Icon = "LOCAL/ICONESD/IS/40ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png",
                Titre = "Creativity/Think out the box",
                Description = "Faculté d'oser et de proposer, de saisir des opportunités et de prendre des risques dans ses propositions et ses actions",
                Tasks =
                {
                    new Domain.Entities.Task()
                    {
                        Description="Proposer une idée innovante/insprirante",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Ne pas attendre les directives de la hiérarchie",
                        Points="100"
                    }

                }
            };
            Skill s3 = new()
            {
                Id = Guid.Parse("3166e121-c09d-4033-8531-5475927e646d"),
                Icon = "LOCAL/ICONESD/IS/60ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png",
                Titre = "Auto Self Management",
                Description = "Faculté d'avoir un regard sue soi (action parcours) et de comprendre en se décentrant, sa propre activité, sa propre position, des propres sentiments et émotions leurs causes et leurs conséquences",
                Tasks =
                {
                    new Domain.Entities.Task()
                    {
                        Description="Rechercher et utiliser des faits pour résoudre les conflits",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Recourir à une tierce personne quand le conflit devient compliqué",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Créer des conditions favorables lors des réunions/échanges pour éviter les conflits",
                        Points="100"
                    }

                }
            };
            Skill s4 = new()
            {
                Id = Guid.Parse("4166e121-c09d-4033-8531-5475927e646d"),
                Icon = "LOCAL/ICONESD/IS/80ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png",
                Titre = "Conflict resolution",
                Description = "Être garant de la qualité des relations avec les autres",
                Tasks =
                {
                    new Domain.Entities.Task()
                    {
                        Description="Comprendre les problèmes des autres et les aider",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Encourager et remercier le travail des autres",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Être positif et ne pas se plaindre",
                        Points="100"
                    }

                }
            };
            Skill s5 = new()
            {
                Id = Guid.Parse("5166e121-c09d-4033-8531-5475927e646d"),
                Icon = "LOCAL/ICONESD/IS/10ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png",
                Titre = "Human relationship/Behavior",
                Description = "Capacité à instaurer et à manager des relations de coopération positive",
                Tasks =
                {
                    new Domain.Entities.Task()
                    {
                        Description="Comprendre les problèmes des autres et les aider",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Encourager et remercier le travail des autres",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Être positif et ne pas se plaindre",
                        Points="100"
                    }

                }
            };
            Skill s6 = new()
            {
                Id = Guid.Parse("6166e121-c09d-4033-8531-5475927e646d"),
                Icon = "LOCAL/ICONESD/IS/70ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png",
                Titre = "Ethics/ Valeurs entreprise",
                Description = "Être exemplaire dans l'application de l'éthique et le règlement intérieur",
                Tasks =
                {
                 new Domain.Entities.Task()
                    {
                        Description="Respecter le règlement intérieur de l'entreprise ; horaires, congés, espace de travail",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Respecter les valeurs de l'entreprise",
                        Points="100"
                    }

                }
            };
            Skill s7 = new()
            {
                Id = Guid.Parse("7166e121-c09d-4033-8531-5475927e646d"),
                Icon = "LOCAL/ICONESD/IS/10ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png",
                Titre = "Communication",
                Description = "Avoir la capacité à bien communiquer verbalement et à l'écrit",
                Tasks =
                {
                    new Domain.Entities.Task()
                    {
                        Description="Communiquer sans violence",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Communiquer bien dans les langues étrangères requises",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Suivre des formations/participer à des conférences en communication",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Participer et interagir activement aux différents échanges (Réunions projets, meetups, Talks, réunion internes)",
                        Points="100"
                    }

                }
            };
            Skill s8 = new()
            {
                Id = Guid.Parse("8166e121-c09d-4033-8531-5475927e646d"),
                Icon = "LOCAL/ICONESD/IS/00ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png",
                Titre = "Teamwork",
                Description = "Être capable de composer avec l'équipe : Aider, partager, collaborer et cohésion",
                Tasks =
                {
                    new Domain.Entities.Task()
                    {
                        Description="Coacher un membre de l'équipe",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Utiliser les outils de collaboration",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Organiser et animer des réunions avec son équipe",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Partager des bests practises / savoir-faire dans son domaine d'expertise",
                        Points="100"
                    }

                }
            };
            Skill s9 = new()
            {
                Id = Guid.Parse("9166e121-c09d-4033-8531-5475927e646d"),
                Icon = "LOCAL/ICONESD/IS/50ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png",
                Titre = "Initiative/Volontariat",
                Description = "Avoir l'initiative pour évoluer ou aider l'entreprise pour l'atteinte de ses objectifs",
                Tasks =
                {
                    new Domain.Entities.Task()
                    {
                        Description="Se porter volontaire pour une action dans son périmètre mais sans qu'on lui demande",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Se porter volontaire pour une action hors son périmètre",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Acquérir de nouvelles compétences techniques/fonctionnelles",
                        Points="100"
                    }

                }
            };
            Skill s10 = new()
            {
                Id = Guid.Parse("0166e121-c09d-4033-8531-5475927e646d"),
                Icon = "LOCAL/ICONESD/IS/12ac30a3-6e7c-4d4f-8942-aea25c0b4fc3.png",
                Titre = "Critical/Analytical Thinking",
                Description = "Faculté d'observer et de questionner relationnellement une situation, faculté de rechercher et de comprendre l'information, faculté d'évaluer l'importance ou la pertinence de chaque élément d'une information",
                Tasks =
                {
                    new Domain.Entities.Task()
                    {
                        Description="Evaluer la problématique / besoin en se posant toutes les questions",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Diviser la problématique/besoin en sous problématiques/besoins plus simples",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Analyser et évaluer chaque sous problématique en s'appuyant sur toutes les connaissances au-delà du soi",
                        Points="100"
                    },
                     new Domain.Entities.Task()
                    {
                        Description="Formuler, organiser et partager toutes les idées possibles sous forme de synthèse et sortir avec des conclusions",
                        Points="100"
                    }

                }
            };
            listSkill.Add(s);
            listSkill.Add(s2);
            listSkill.Add(s3);
            listSkill.Add(s4);
            listSkill.Add(s5);
            listSkill.Add(s6);
            listSkill.Add(s7);
            listSkill.Add(s8);
            listSkill.Add(s9);
            listSkill.Add(s10);
            return listSkill;

        }
        public List<RecognitionType> InitDataRecs()
        {
            var listRec = new List<RecognitionType>();

            RecognitionType r1 = new()
            {
                Code="Co",
                Libelle= "Communication",
                IconPath= "LOCAL/ICONESD/IM/00cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png"
            };
            RecognitionType r2 = new()
            {
                Code = "Cr",
                Libelle = "Creativity",
                IconPath = "LOCAL/ICONESD/IM/10cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png"
            };
            RecognitionType r3 = new()
            {
                Code = "Le",
                Libelle = "Leadership",
                IconPath = "LOCAL/ICONESD/IM/80cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png"
            };
            RecognitionType r4 = new()
            {
                Code = "Pe",
                Libelle = "Performance",
                IconPath = "LOCAL/ICONESD/IM/40cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png"
            };
            RecognitionType r5 = new()
            {
                Code = "Re",
                Libelle = "Respect",
                IconPath = "LOCAL/ICONESD/IM/80cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png"
            };
            RecognitionType r6 = new()
            {
                Code = "Te",
                Libelle = "Teamwork",
                IconPath = "LOCAL/ICONESD/IM/50cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png"
            };
            RecognitionType r7 = new()
            {
                Code = "Tr",
                Libelle = "Trust",
                IconPath = "LOCAL/ICONESD/IM/60cc30a3-6e7c-4d4f-8942-aea25c0b4fc3.png"
            };
            listRec.Add(r1);
            listRec.Add(r2);
            listRec.Add(r3);
            listRec.Add(r4);
            listRec.Add(r5);
            listRec.Add(r6);
            listRec.Add(r7);
            return listRec;
        }
        public async Task<Boolean> UpdateDBAsync()
        {
            var skill = await _synapseContext.Skills.Where(x => x.Id == InitGuid).FirstOrDefaultAsync();
            if (skill != null)
                return false;
            try
            {
                // Init skills
                var listSkill = new List<Skill>();
                listSkill = InitDataSkills();
                await _synapseContext.Skills.AddRangeAsync(listSkill);
                await _synapseUnitOfWork.SaveAsync();

                // init recTypes
                var listRec = new List<RecognitionType>();
                listRec = InitDataRecs();
                await _synapseContext.RecognitionTypes.AddRangeAsync(listRec);
                await _synapseUnitOfWork.SaveAsync();

                return true;
            }
            catch
            {
                return false;
            }
        }


    }
}
