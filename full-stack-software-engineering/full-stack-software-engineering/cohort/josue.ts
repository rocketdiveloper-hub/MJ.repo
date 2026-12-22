export interface CohortMember {
  name: string;
  location: string;
  goals: string[];
  githubUrl?: string;
}

const me: CohortMember = {
  name: "Josue",
  location: "Nairobi",
  goals: ["become a confident full-stack developer", "ship real projects"],
  githubUrl: "https://github.com/josue",
};

export function introduce(member: CohortMember): string {
  const goals = member.goals.join(" and ");
  return `Hi, I'm ${member.name} from ${member.location}, and my goals are to ${goals}.`;
}

console.log(introduce(me));
